-- These assertions run after the real script in the same lexical scope.
assert(#ArrowList == 0 and #SelectedArrows == 0, "missing Arrows should not block startup")
assert(controls["Arrow Type (Multi-Select)"].config.Options[1] == "None Found")
local arrows = storage:Add(node("Arrows", "Folder"))
arrows:Add(node("Corrosive Arrow", "Part"))
arrows:Add(node("Arrow", "Part"))
controls["Refresh Arrows"].config.Callback()
assert(#ArrowList == 2 and ArrowList[1] == "Arrow" and SelectedArrows[1] == "Arrow")
controls["Arrow Type (Multi-Select)"].config.Callback({"None Found", "Corrosive Arrow"})
assert(#SelectedArrows == 1 and GetNextArrow() == "Corrosive Arrow")
assert(DialogMap.Merchant == prompt and SelectedDialogNPC == "Merchant")
controls["Trigger Dialog"].config.Callback()
assert(firedPrompt == prompt)
controls["Search NPC"].config.Callback("missing")
assert(SelectedDialogNPC == nil)
assert(GetRemote("Bank") == nil)
local remotes = storage:Add(node("Remotes", "Folder"))
local wrongBank = remotes:Add(node("Bank", "RemoteEvent"))
assert(GetRemote("Bank") == nil, "wrong remote type must be rejected")
wrongBank.ClassName = "RemoteFunction"
assert(GetRemote("Bank") == wrongBank)
assert(ReferenceData.Arrows.entries["Corrosive Arrow"].Part == 1)
assert(ReferenceData.Remotes.entries.Bank.RemoteFunction == 1)
controls["Snapshot Category"].config.Callback({"Arrows"})
controls["Search Snapshot"].config.Callback("corrosive")
assert(#ReferenceResults() == 1 and ReferenceResults()[1] == "Corrosive Arrow")
controls["Reference Entry"].config.Callback({"Corrosive Arrow"})
assert(ReferenceEntryLabel.text == "Corrosive Arrow: Part")
assert(BuildItemString(nil) == "None")
assert(BuildItemString({Value = nil, GetAttribute = function() return nil end}) == "None")
-- The roll loop uses only observed payloads, respects selection, and has one worker.
local roll = remotes:Add(node("Roll", "RemoteEvent"))
local rollCalls = {}
function roll:FireServer(...) table.insert(rollCalls, table.pack(...)) end
local toggleRoll = controls["God Mode"].config.Callback
local toggleKira = controls["God Mode (Kiramisu+Dancer)"].config.Callback
local selectRoll = controls["Roll Variants (Multi-Select)"].config.Callback
controls["Set Delay"].config.Callback("0")
assert(GodModeDelay == 0.325, "unsafe delay must be rejected")
toggleRoll(true)
local normalLoop = task.threads[#task.threads]
assert(task.step(normalLoop) == 0.325 and rollCalls[1].n == 0)
assert(task.step(normalLoop) == 0.325 and rollCalls[2].n == 1 and rollCalls[2][1].Dive == true)
toggleKira(true)
local kiraLoop = task.threads[#task.threads]
local rollCount = #rollCalls
task.step(normalLoop)
assert(#rollCalls == rollCount, "superseded roll loop must stop")
assert(task.step(kiraLoop) == 0.32 and rollCalls[#rollCalls].n == 0)
selectRoll({"Dive", "Dive", "Unsupported"})
assert(#SelectedRollVariants == 1)
assert(task.step(kiraLoop) == 0.32 and rollCalls[#rollCalls][1].Dive == true)
selectRoll({})
rollCount = #rollCalls
assert(task.step(kiraLoop) == 0.5 and #rollCalls == rollCount)
selectRoll({"Normal"})
roll.Name = "MissingRoll"
assert(task.step(kiraLoop) == 0.5, "missing roll remote must back off")
roll.Name = "Roll"
toggleKira(false)
local resumedNormal = task.threads[#task.threads]
assert(task.step(resumedNormal) == 0.325 and rollCalls[#rollCalls].n == 0)
toggleRoll(false)
rollCount = #rollCalls
task.step(resumedNormal)
assert(#rollCalls == rollCount, "disabled roll loop must stop")

-- Timing inputs reject invalid values and are reflected in subsequent pulses.
controls["Parry Hold (seconds)"].config.Callback("0.2")
controls["Parry Gap (seconds)"].config.Callback("0.1")
controls["Parry Gap (seconds)"].config.Callback("0")
controls["Parry Hold (seconds)"].config.Callback("not a number")
assert(AutoParryHold == 0.2 and AutoParryGap == 0.1)
local block = remotes:Add(node("Block", "RemoteEvent"))
local blockCalls = {}
function block:FireServer(value) table.insert(blockCalls, value) end
local toggleParry = controls["Auto Parry"].config.Callback
toggleParry(true)
local first = task.threads[#task.threads]
assert(task.step(first) == 0.2 and blockCalls[#blockCalls] == true)
toggleParry(false)
assert(blockCalls[#blockCalls] == false)
toggleParry(true)
local second = task.threads[#task.threads]
assert(task.step(second) == 0.2 and blockCalls[#blockCalls] == true)
local before = #blockCalls
task.step(first)
assert(#blockCalls == before, "stale loop must not release a newer pulse")
assert(task.step(second) == 0.1 and blockCalls[#blockCalls] == false)
toggleParry(false)
block.Name = "MissingBlock"
toggleParry(true)
local missing = task.threads[#task.threads]
assert(task.step(missing) == 0.5, "missing remote must back off")
toggleParry(false)

-- Ping adjustment is smoothed, bounded, can be disabled, and falls back to base.
local function near(a, b) return math.abs(a - b) < 0.000001 end
block.Name = "Block"
UpdateParryPing(true, 0.2)
assert(near(GetParryHold(), 0.25), "200ms ping should add 50ms to the base")
toggleParry(true)
local adaptive = task.threads[#task.threads]
assert(near(task.step(adaptive), 0.25), "the pulse must use the adapted hold")
toggleParry(false)
UpdateParryPing(true, 0.4)
assert(near(AutoParryPing, 0.25), "sample must be smoothed")
assert(near(GetParryHold(), 0.2625))
controls["Auto Parry Ping Adjustment"].config.Callback(false)
assert(near(GetParryHold(), 0.2))
controls["Auto Parry Ping Adjustment"].config.Callback(true)
UpdateParryPing(false, nil)
assert(AutoParryPing == nil and near(GetParryHold(), 0.2), "failed sample must fall back")
UpdateParryPing(true, 4)
assert(near(GetParryHold(), 0.32), "ping adjustment must be capped")
UpdateParryPing(true, 0/0)
assert(AutoParryPing == nil and near(GetParryHold(), 0.2), "invalid ping must fall back")

-- Observe delayed hitbox warnings without triggering any combat remotes.
local toggleWarnings = controls["Attack Warning Assistant"].config.Callback
toggleWarnings(true)
local warningLoop = task.threads[#task.threads]
assert(task.step(warningLoop) == 0.1)
assert(AttackWarningLabel.text == "Attack warnings: waiting for remote")
local warningRemote = remotes:Add(node("AttackWarning", "RemoteEvent"))
warningRemote.OnClientEvent = event()
local character = node("Tester", "Model")
local root = character:Add(node("HumanoidRootPart", "Part"))
root.Position = vector(0, 0, 0)
player.Character = character
assert(task.step(warningLoop) == 0.1)
assert(AttackWarningLabel.text == "Attack warnings: no active warning")
warningRemote.OnClientEvent:Fire(vector(3, 100, 4), 6, 10)
assert(#ActiveAttackWarnings == 1)
UpdateAttackWarningDisplay()
assert(string.find(AttackWarningLabel.text, "5 / 6 studs horizontally | inside", 1, true))
warningRemote.OnClientEvent:Fire(vector(0, 0, 0), -1, 1)
warningRemote.OnClientEvent:Fire(vector(0, 0, 0), 10, 0/0)
warningRemote.OnClientEvent:Fire("not a vector", 10, 1)
assert(#ActiveAttackWarnings == 1, "invalid warning payloads must be ignored")
ActiveAttackWarnings[1].expires = os.clock() - 1
UpdateAttackWarningDisplay()
assert(#ActiveAttackWarnings == 0 and AttackWarningLabel.text == "Attack warnings: no active warning")
warningRemote.Name = "OldAttackWarning"
local replacement = remotes:Add(node("AttackWarning", "RemoteEvent"))
replacement.OnClientEvent = event()
assert(task.step(warningLoop) == 0.1)
warningRemote.OnClientEvent:Fire(vector(0, 0, 0), 5, 10)
assert(#ActiveAttackWarnings == 0, "old remote listener must be disconnected")
replacement.OnClientEvent:Fire(vector(20, 0, 0), 5, 10)
assert(#ActiveAttackWarnings == 1)
UpdateAttackWarningDisplay()
assert(string.find(AttackWarningLabel.text, "outside", 1, true))
player.Character = nil
UpdateAttackWarningDisplay()
assert(AttackWarningLabel.text == "Attack warnings: character unavailable")
toggleWarnings(false)
assert(AttackWarningLabel.text == "Attack warnings: disabled")
replacement.OnClientEvent:Fire(vector(0, 0, 0), 10, 1)
assert(#ActiveAttackWarnings == 0, "disabled listener must not retain warnings")
task.step(warningLoop)

-- Local Sandevistan visuals react to short, fast moves only with equipped boots.
local toggleSandevistan = controls["Sandevistan Local FX"].config.Callback
local fxCharacter = node("Tester", "Model")
local fxRoot = fxCharacter:Add(node("HumanoidRootPart", "Part"))
fxRoot.Transparency = 1
fxRoot.Position = vector(0, 0, 0)
local fxTorso = fxCharacter:Add(node("Torso", "Part"))
fxTorso.CFrame = setmetatable({}, {__sub = function(_, _) return "previous-frame" end})
player.Character = fxCharacter
toggleSandevistan(true)
runService.Heartbeat:Fire(0.016)
assert(SandevistanLabel.text == "Sandevistan: equip real Storm Boots")
assert(not LooksLikeStormDash(10, 0.3) and not LooksLikeStormDash(2, 0.016))
assert(LooksLikeStormDash(10, 0.016))
local equipped = player:Add(node("EquippedAccessories", "Folder"))
local boots = equipped:Add(node("1", "StringValue"))
boots.Value = "Storm Boots"
runService.Heartbeat:Fire(0.016)
assert(SandevistanLabel.text == "Sandevistan: roll normally | effects are local")
local beforeFX = #createdInstances
local respawned = node("Respawned", "Model")
local respawnRoot = respawned:Add(node("HumanoidRootPart", "Part"))
respawnRoot.Position = vector(500, 0, 0)
player.Character = respawned
runService.Heartbeat:Fire(0.016)
assert(#createdInstances == beforeFX, "respawn must reset the movement baseline")
player.Character = fxCharacter
runService.Heartbeat:Fire(0.016)
fxRoot.Position = vector(10, 0, 0)
runService.Heartbeat:Fire(0.016)
assert(#createdInstances == beforeFX + 2, "one local tint and one ghost folder should be created")
local tint = createdInstances[beforeFX + 1]
local ghosts = createdInstances[beforeFX + 2]
local ghost = clonedParts[#clonedParts]
assert(tint.Parent == lighting and tint.tweened)
assert(ghosts.Parent == workspace.CurrentCamera)
assert(ghost.Parent == ghosts and ghost.CFrame == "previous-frame" and ghost.tweened)
assert(ghost.Anchored and not ghost.CanCollide and not ghost.CanTouch and not ghost.CanQuery)
toggleSandevistan(false)
assert(tint.destroyed and ghosts.destroyed and SandevistanConnection == nil)
local countFX = #createdInstances
fxRoot.Position = vector(20, 0, 0)
runService.Heartbeat:Fire(0.016)
assert(#createdInstances == countFX, "disabled helper must stop observing")
controls["Preview Sandevistan Local FX"].config.Callback()
assert(#createdInstances == countFX + 2, "preview should work even while disabled")
StopSandevistan()
for _, callback in ipairs(task.delayed) do callback() end

local statuses = player:Add(node("Statuses", "Folder"))
AutoShootEnabled = true
StartCooldownRemover()
local ranged = statuses:Add(node("RangedCooldown", "Folder"))
assert(ranged.destroyed)
StopCooldownRemover()
local later = statuses:Add(node("RangedCooldown", "Folder"))
assert(not later.destroyed, "stopped watcher must disconnect child listener")
CooldownToggleEnabled = true
StartMultiCooldownRemover()
local technique = statuses:Add(node("TechniqueCooldown", "Folder"))
assert(technique.destroyed)
StopMultiCooldownRemover()
local laterTechnique = statuses:Add(node("TechniqueCooldown", "Folder"))
assert(not laterTechnique.destroyed)
print("Roblox mock integration checks passed")
