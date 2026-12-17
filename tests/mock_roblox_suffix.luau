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

-- Experimental Morline uses the first eligible tagged mob on the swept path.
local toggleMorline = controls["Sandevistan Morline (Experimental)"].config.Callback
local ownHumanoid = fxCharacter:Add(node("Humanoid", "Humanoid"))
ownHumanoid.Health = 100
local skills = player:Add(node("CharacterSkills", "Folder"))
local skill = skills:Add(node("Morline", "BoolValue"))
local mobsFolder = workspace:Add(node("Mobs", "Folder"))
local function makeMob(name, position, health, friendly)
    local mob = mobsFolder:Add(node(name, "Model"))
    local mobRoot = mob:Add(node("Root", "Part"))
    mobRoot.Position = position
    mob.PrimaryPart = mobRoot
    local humanoid = mob:Add(node("Humanoid", "Humanoid"))
    humanoid.Health = health
    mob:SetAttribute("Friendly", friendly)
    return mob, humanoid
end
local laterMob = makeMob("Later", vector(8, 0, 0), 100, false)
local earlierMob, earlierHumanoid = makeMob("Earlier", vector(3, 0, 1), 100, false)
local friendlyMob = makeMob("Friendly", vector(1, 0, 0), 100, true)
local deadMob = makeMob("Dead", vector(2, 0, 0), 0, false)
local farMob = makeMob("Far", vector(4, 0, 8), 100, false)
local widenedMob, widenedHumanoid = makeMob("Widened", vector(4, 0, 7), 100, false)
collectionService.mobs = {widenedMob, farMob}
assert(FindMorlineTarget(vector(0, 0, 0), vector(10, 0, 0)) == widenedHumanoid, "new search range should include targets seven studs from the path")
collectionService.mobs = {farMob}
assert(FindMorlineTarget(vector(0, 0, 0), vector(10, 0, 0)) == nil, "targets at the eight-stud boundary remain outside")
collectionService.mobs = {laterMob, friendlyMob, farMob, deadMob, earlierMob}
local target, point, targetName = FindMorlineTarget(vector(0, 0, 0), vector(10, 0, 0))
assert(target == earlierHumanoid and targetName == "Earlier" and point.X == 3)
assert(FindMorlineTarget(vector(0, 0, 0), vector(0, 0, 0)) == nil)
toggleMorline(true)
assert(SandevistanMorlineLabel.text == "Morline dash: enable Sandevistan Local FX first")
local beforeMorline = #rollCalls
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline, "disabled FX must not send a request")
toggleSandevistan(true)
fxRoot.Position = vector(0, 0, 0)
runService.Heartbeat:Fire(0.016)
fxRoot.Position = vector(10, 0, 0)
runService.Heartbeat:Fire(0.016)
assert(#rollCalls == beforeMorline + 1, "detected dash should send one request")
local request = rollCalls[#rollCalls][1]
assert(request.Morline == true and request.Got == earlierHumanoid)
assert(request.Origin.X == 0 and request.End.X == 10 and request.GotPos.X == 3)
assert(request.Dist == 10 and request.Look.X == 1 and request.Look.Z == 0)
assert(string.find(SandevistanMorlineLabel.text, "hit unconfirmed", 1, true))
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1 and SandevistanMorlineLabel.text == "Morline dash: local cooldown")
toggleSandevistan(false)
toggleSandevistan(true)
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1, "re-enabling must not reset cooldown")
SandevistanMorlineNextAttempt = 0
skill.Name = "MissingMorline"
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1 and SandevistanMorlineLabel.text == "Morline dash: skill missing")
skill.Name = "Morline"
roll.Name = "MissingRoll"
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1 and SandevistanMorlineLabel.text == "Morline dash: Roll remote unavailable")
roll.Name = "Roll"
collectionService.mobs = {friendlyMob, deadMob, farMob}
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1 and SandevistanMorlineLabel.text == "Morline dash: no eligible mob on path")
local getTagged = collectionService.GetTagged
function collectionService:GetTagged() error("unavailable") end
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 1 and SandevistanMorlineLabel.text == "Morline dash: mob list unavailable")
collectionService.GetTagged = getTagged
collectionService.mobs = {widenedMob}
TrySandevistanMorline(fxCharacter, vector(0, 0, 0), vector(10, 0, 0))
assert(#rollCalls == beforeMorline + 2 and rollCalls[#rollCalls][1].Got == widenedHumanoid, "wider-range target should receive a request")
toggleMorline(false)
toggleSandevistan(false)

-- Fall collision is manual, gated, and changes only the player's velocity.
local toggleFall = controls["Enable Fall Collision Experiment"].config.Callback
local burst = controls["Fall Collision Burst"].config.Callback
local fallLabel = labels["Fall collision: disabled"]
fxRoot.Position = vector(0, 20, 0)
fxRoot.AssemblyLinearVelocity = vector(2, -10, 3)
local state = Enum.HumanoidStateType.Running
function ownHumanoid:GetState() return state end
player.Character = fxCharacter
earlierMob.PrimaryPart.Position = vector(0, 0, 0)
collectionService.mobs = {earlierMob}
burst()
assert(fallLabel.text == "Fall collision: enable experiment first" and fxRoot.AssemblyLinearVelocity.Y == -10)
toggleFall(true)
burst()
assert(fallLabel.text == "Fall collision: must be in freefall" and fxRoot.AssemblyLinearVelocity.Y == -10)
state = Enum.HumanoidStateType.Freefall
collectionService.mobs = {friendlyMob, deadMob}
burst()
assert(fallLabel.text == "Fall collision: no eligible mob directly below" and fxRoot.AssemblyLinearVelocity.Y == -10)
collectionService.mobs = {earlierMob}
fxRoot.Anchored = true
burst()
assert(fallLabel.text == "Fall collision: character unavailable")
fxRoot.Anchored = false
collectionService.GetTagged = function() error("unavailable") end
burst()
assert(fallLabel.text == "Fall collision: mob list unavailable" and fxRoot.AssemblyLinearVelocity.Y == -10)
collectionService.GetTagged = getTagged
local oldRollCount = #rollCalls
burst()
assert(fxRoot.AssemblyLinearVelocity.X == 2 and fxRoot.AssemblyLinearVelocity.Y == -175 and fxRoot.AssemblyLinearVelocity.Z == 3)
assert(fallLabel.text == "Fall collision: burst toward Earlier | damage unconfirmed" and #rollCalls == oldRollCount)
fxRoot.AssemblyLinearVelocity = vector(2, -10, 3)
toggleFall(false)
toggleFall(true)
burst()
assert(fallLabel.text == "Fall collision: local cooldown" and fxRoot.AssemblyLinearVelocity.Y == -10)
toggleFall(false)

-- One manual skill request uses the selected slot and nearest eligible mob.
local skillButton = controls["Use Aimed Skill on Nearest Mob"].config.Callback
local skillStatus = labels["Aimed skill: choose your in-game slot"]
local chooseSlot = controls["Aimed Skill Slot"].config.Callback
fxRoot.Position = vector(0, 0, 0)
earlierMob.PrimaryPart.Position = vector(5, 0, 0)
laterMob.PrimaryPart.Position = vector(20, 0, 0)
friendlyMob.PrimaryPart.Position = vector(1, 0, 0)
collectionService.mobs = {laterMob, friendlyMob, deadMob, earlierMob}
chooseSlot({"4"})
skillButton()
assert(skillStatus.text == "Aimed skill: SkillKey remote unavailable")
local skillRemote = remotes:Add(node("SkillKey", "RemoteEvent"))
local skillCalls = {}
function skillRemote:FireServer(...) table.insert(skillCalls, table.pack(...)) end
skillRemote.ClassName = "RemoteFunction"
skillButton()
assert(skillStatus.text == "Aimed skill: SkillKey remote unavailable" and #skillCalls == 0)
skillRemote.ClassName = "RemoteEvent"
ownHumanoid.Health = 0
skillButton()
assert(skillStatus.text == "Aimed skill: character unavailable" and #skillCalls == 0)
ownHumanoid.Health = 100
fxCharacter:SetAttribute("BowCharge", true)
skillButton()
assert(skillStatus.text == "Aimed skill: unavailable while bow charging" and #skillCalls == 0)
fxCharacter:SetAttribute("BowCharge", false)
collectionService.GetTagged = function() error("unavailable") end
skillButton()
assert(skillStatus.text == "Aimed skill: mob list unavailable" and #skillCalls == 0)
collectionService.GetTagged = getTagged
collectionService.mobs = {friendlyMob, deadMob}
skillButton()
assert(skillStatus.text == "Aimed skill: no eligible mob within 150 studs" and #skillCalls == 0)
earlierMob.PrimaryPart.Position = vector(151, 0, 0)
collectionService.mobs = {earlierMob}
skillButton()
assert(skillStatus.text == "Aimed skill: no eligible mob within 150 studs" and #skillCalls == 0)
earlierMob.PrimaryPart.Position = vector(5, 0, 0)
collectionService.mobs = {laterMob, friendlyMob, deadMob, earlierMob}
chooseSlot({"99"}) -- invalid input must leave the prior choice intact
skillButton()
assert(#skillCalls == 1 and skillCalls[1].n == 2 and skillCalls[1][1].X == 5 and skillCalls[1][2] == 4)
assert(skillStatus.text == "Aimed skill: slot 4 request sent toward Earlier (unconfirmed)")
skillButton()
assert(#skillCalls == 1 and skillStatus.text == "Aimed skill: local cooldown")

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

-- Wesker uses Kai GuyOld's real animation assets, not procedural joint edits.
local weskerButton = controls["Wesker Dodge"].config.Callback
local weskerLabel = labels["Wesker Dodge: disabled"]
local ownAnimator = ownHumanoid:Add(node("Animator", "Animator"))
local playedTracks = {}
function ownAnimator:LoadAnimation(animation)
    local track = {AnimationId = animation.AnimationId, Stopped = event()}
    function track:Play(fade, weight, speed) self.played, self.speed = true, speed end
    function track:Stop() self.stopped = true; self.Stopped:Fire() end
    function track:Destroy() self.destroyed = true end
    table.insert(playedTracks, track)
    return track
end
local oldRally = statuses:Add(node("RallyMana", "IntValue"))
oldRally.Value = 3
fxRoot.CFrame = {LookVector = vector(0, 0, -1), RightVector = vector(1, 0, 0)}
fxRoot.AssemblyLinearVelocity = vector(3, -4, 2)
ownHumanoid.MoveDirection = vector(1, 0, 0)
ownHumanoid.RigType = Enum.HumanoidRigType.R6
local r6Joint = fxTorso:Add(node("RootJoint", "Motor6D"))
local initialC0 = CFrame.Angles(0, 0, 0)
r6Joint.C0 = initialC0
local trailStart = #task.delayed
weskerButton()
assert(weskerLabel.text == "Wesker Dodge: enabled | awaiting RallyMana")
assert(#task.delayed == trailStart, "existing status must not trigger")
statuses:Add(node("RallyRegen", "IntValue"))
oldRally.Value = 2
oldRally.Changed:Fire(2)
assert(#task.delayed == trailStart, "other statuses and decay must not trigger")
local createdBeforeDodge = #createdInstances
oldRally.Value = 3
oldRally.Changed:Fire(3)
local firstTrack = playedTracks[#playedTracks]
assert(firstTrack.played and firstTrack.speed == 1.6 and firstTrack.Priority == Enum.AnimationPriority.Action)
assert(firstTrack.AnimationId == "rbxassetid://8796287850" or firstTrack.AnimationId == "rbxassetid://8796290290", "must use Kai GuyOld dodge assets")
assert(r6Joint.C0 == initialC0, "must not modify Motor6D poses")
local weskerFlash = createdInstances[createdBeforeDodge + 2]
assert(weskerFlash.Name == "KimpilWeskerFlash" and weskerFlash.Parent == lighting)
controls["Wesker Dodge Flash"].config.Callback(false)
assert(weskerFlash.destroyed, "disabling flashes removes active flash")
controls["Wesker Dodge Flash"].config.Callback(true)
assert(fxRoot.AssemblyLinearVelocity.X == 50 and fxRoot.AssemblyLinearVelocity.Y == -4 and fxRoot.AssemblyLinearVelocity.Z == 0)
assert(#task.delayed == trailStart + 10, "watchdog, flash, and eight trail frames")
task.delayed[trailStart + 3]()
local weskerFolder = createdInstances[#createdInstances]
assert(weskerFolder.Name == "KimpilWeskerAfterimage" and weskerFolder.Parent == workspace.CurrentCamera)
assert(clonedParts[#clonedParts].Anchored and not clonedParts[#clonedParts].CanCollide)
local delayedCount = #task.delayed
oldRally.Value = 1
oldRally.Changed:Fire(1)
oldRally.Value = 3
oldRally.Changed:Fire(3)
assert(#task.delayed == delayedCount, "refresh while animating should be queued")
firstTrack.Stopped:Fire()
assert(firstTrack.destroyed and #task.delayed == delayedCount + 9, "completion should start queued animation")
local secondTrack = playedTracks[#playedTracks]
task.delayed[delayedCount + 1]()
assert(secondTrack.stopped and secondTrack.destroyed, "watchdog stops stalled animation")
controls["Wesker Dodge Flash"].config.Callback(false)
mockClock += 1
ownHumanoid.RigType = Enum.HumanoidRigType.R15
ownHumanoid.MoveDirection = vector(0, 0, 0)
oldRally.Value = 1
oldRally.Changed:Fire(1)
oldRally.Value = 3
oldRally.Changed:Fire(3)
local r15Track = playedTracks[#playedTracks]
assert(r15Track.played and fxRoot.AssemblyLinearVelocity.Z == 50 and fxRoot.AssemblyLinearVelocity.Y == -4, "R15 requests the same asset and backward fallback")
weskerButton()
assert(r15Track.stopped and r15Track.destroyed and r6Joint.C0 == initialC0 and weskerFolder.destroyed, "disable stops animation and cleans visuals")
local disabledCount = #task.delayed
oldRally.Value = 1
oldRally.Changed:Fire(1)
oldRally.Value = 3
oldRally.Changed:Fire(3)
assert(#task.delayed == disabledCount, "disabled listener cannot trigger")
weskerButton()
player.ChildRemoved:Fire(statuses)
oldRally.Value = 1
oldRally.Changed:Fire(1)
oldRally.Value = 3
oldRally.Changed:Fire(3)
assert(#task.delayed == disabledCount, "removed status folder must disconnect")
local replacementStatuses = player:Add(node("Statuses", "Folder"))
local newRally = replacementStatuses:Add(node("RallyMana", "IntValue"))
assert(#task.delayed == disabledCount + 9, "new status folder must be watched")
local respawnTrack = playedTracks[#playedTracks]
player.CharacterAdded:Fire(fxCharacter)
assert(respawnTrack.stopped and respawnTrack.destroyed, "respawn stops active animation")
replacementStatuses.ChildRemoved:Fire(newRally)
local afterRespawn = #task.delayed
newRally.Value = 2
newRally.Changed:Fire(2)
assert(#task.delayed == afterRespawn, "removed status must disconnect")
weskerButton()

-- The unreliable parry event supplements status refreshes, matching one event
-- in either order while leaving distinct parries eligible for another pose.
statuses.Name, replacementStatuses.Name = "OldStatuses", "OldStatuses2"
mockClock += 1
weskerButton()
local parry = node("Parry", "UnreliableRemoteEvent")
parry.OnClientEvent = event()
remotes:Add(parry)
local hybridStart = #task.delayed
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == hybridStart, "parry without Rally or active status must not trigger")
local tree = player:Add(node("SkillTree", "Folder"))
tree:Add(node("Rally", "IntValue"))
parry.OnClientEvent:Fire(nil, 1, false, fxCharacter)
parry.OnClientEvent:Fire(nil, 2, false, respawned)
parry.OnClientEvent:Fire(nil, 2, false, nil)
assert(#task.delayed == hybridStart, "only a local character's kind-2 parry qualifies")
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == hybridStart + 9, "qualifying parry should trigger even before the status is replicated")
local freshStatuses = player:Add(node("Statuses", "Folder"))
local freshRally = freshStatuses:Add(node("RallyMana", "IntValue"))
assert(#task.delayed == hybridStart + 9, "status following the parry should be deduplicated")
task.delayed[hybridStart + 1]()
assert(#task.delayed == hybridStart + 9, "deduplication must not queue a second pose")
mockClock += 1
local statusFirstStart = #task.delayed
freshRally.Value = 3
freshRally.Changed:Fire(3)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
task.delayed[statusFirstStart + 1]()
assert(#task.delayed == statusFirstStart + 9, "parry after status must also deduplicate")
mockClock += 1
local twoParries = #task.delayed
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
task.delayed[twoParries + 1]()
assert(#task.delayed == twoParries + 18, "distinct same-source parries should queue a follow-up pose")
task.delayed[twoParries + 10]()
parry.Name = "OldParry"
remotes.ChildRemoved:Fire(parry)
local beforeReplace = #task.delayed
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == beforeReplace, "removed parry event must be disconnected")
local newParry = node("Parry", "UnreliableRemoteEvent")
newParry.OnClientEvent = event()
remotes:Add(newParry)
mockClock += 1
newParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == beforeReplace + 9, "replacement parry event must reconnect")
task.delayed[beforeReplace + 1]()
remotes.Name = "OldRemotes"
storage.ChildRemoved:Fire(remotes)
local afterFolder = #task.delayed
newParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterFolder, "removed remote folder must disconnect")
local replacementRemotes = storage:Add(node("Remotes", "Folder"))
local replacementParry = node("Parry", "UnreliableRemoteEvent")
replacementParry.OnClientEvent = event()
replacementRemotes:Add(replacementParry)
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterFolder + 9, "new remote folder must reconnect")
weskerButton()
local afterOff = #task.delayed
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterOff, "disabled helper must disconnect parry listener")
-- Experimental slash prediction uses matching replicated animation IDs, not
-- contact with a weapon. Test range, filters, track reuse and cleanup.
local templateMobs = storage:Add(node("Mobs", "Folder"))
local thiefTemplate = templateMobs:Add(node("Thief", "Model"))
local slashRef = thiefTemplate:Add(node("Slash1", "Animation"))
slashRef.AnimationId = "rbxassetid://123"
local thief, thiefHum = makeMob("Thief", vector(0, 0, 5), 100, false)
local animator = thiefHum:Add(node("Animator", "Animator"))
local slashAnimation = node("AnyName", "Animation")
slashAnimation.AnimationId = slashRef.AnimationId
local track = {Animation = slashAnimation, TimePosition = 0.12}
local tracks = {track}
function animator:GetPlayingAnimationTracks() return tracks end
fxRoot.Position = vector(0, 0, 0)
fxRoot.AssemblyLinearVelocity = vector(0, -4, 0)
ownHumanoid.MoveDirection = vector(1, 0, 0)
weskerButton()
local predictionToggle = controls["Wesker Thief Slash Prediction (experimental)"].config.Callback
local beforePrediction = #task.delayed
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction, "slash prediction must default off")
predictionToggle(true)
thief:SetAttribute("Friendly", true)
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction, "friendly thieves cannot trigger")
thief:SetAttribute("Friendly", false)
thief.PrimaryPart.Position = vector(20, 0, 0)
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction, "distant thief cannot trigger")
thief.PrimaryPart.Position = vector(0, 0, 5)
slashAnimation.AnimationId = "rbxassetid://999"
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction, "unmatched animation cannot trigger")
slashAnimation.AnimationId = slashRef.AnimationId
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction + 9, "matching nearby slash should trigger a slide")
assert(fxRoot.AssemblyLinearVelocity.X == 50 and fxRoot.AssemblyLinearVelocity.Z == 0 and fxRoot.AssemblyLinearVelocity.Y == -4, "slide must be sideways to attacker")
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction + 9, "the same swing must not repeatedly trigger")
task.delayed[beforePrediction + 1]()
track.TimePosition = 0.01
runService.Heartbeat:Fire(0.1)
track.TimePosition = 0.12
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == beforePrediction + 18, "a reused animation track can trigger on a new swing")
predictionToggle(false)
weskerButton()
local afterPrediction = #task.delayed
track.TimePosition = 0.2
runService.Heartbeat:Fire(0.1)
assert(#task.delayed == afterPrediction, "disabled prediction must disconnect")
-- Missing Animator and load errors should not apply movement or leave the
-- helper stuck; a later trigger can retry after the problem is resolved.
weskerButton()
ownAnimator.ClassName = "MissingAnimator"
fxRoot.AssemblyLinearVelocity = vector(1, -4, 2)
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 1 and weskerLabel.text == "Wesker Dodge: Kai GuyOld animation unavailable")
ownAnimator.ClassName = "Animator"
local loadAnimation = ownAnimator.LoadAnimation
function ownAnimator:LoadAnimation() error("asset load failure") end
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 1 and weskerLabel.text == "Wesker Dodge: Kai GuyOld animation unavailable")
ownAnimator.LoadAnimation = loadAnimation
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 50 and playedTracks[#playedTracks].played, "next trigger can retry")
weskerButton()
-- Reversible local appearance: unavailable templates, R15, sanitization,
-- late descendants, respawn and original transparency restoration.
local kaiToggle = controls["Kai Guy Appearance (Local, R6)"].config.Callback
local kaiStatus = labels["Kai Guy appearance: disabled"]
local names = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart"}
local function appearanceCharacter(rig)
    local model = node("PlayerCharacter", "Model")
    local human = model:Add(node("Humanoid", "Humanoid"))
    human.RigType = rig
    for i, name in ipairs(names) do
        local body = model:Add(node(name, "Part"))
        body.Position = vector(i, 0, 0)
        body.CFrame = CFrame.new(i, 0, 0)
        body.LocalTransparencyModifier = 0.25
    end
    local face = model:FindFirstChild("Head"):Add(node("Face", "Decal"))
    face.Transparency = 0.3
    return model, face
end
local kaiCharacter, originalFace = appearanceCharacter(Enum.HumanoidRigType.R6)
player.Character = kaiCharacter
kaiToggle(true)
runService.RenderStepped:Fire()
assert(kaiStatus.text == "Kai Guy appearance: Kai Guy model unavailable")
assert(kaiCharacter:FindFirstChild("Head").LocalTransparencyModifier == 0.25, "missing template must not hide avatar")
local source = templateMobs:Add(node("Kai Guy", "Model"))
local lastShell, shellScript
function source:Clone()
    local shell = node("Clone", "Model")
    lastShell = shell
    local human = shell:Add(node("Human", "Humanoid"))
    for i, name in ipairs(names) do
        local body = shell:Add(node(name, "Part"))
        body.Position = vector(i, 0, 0)
        body.CFrame = CFrame.new(i, 0, 0)
    end
    local scarf = shell:Add(node("Scarf", "Accessory"))
    local handle = scarf:Add(node("Handle", "Part"))
    handle.Position, handle.CFrame = vector(2, 0.3, 0), CFrame.new(2, 0.3, 0)
    shellScript = shell:Add(node("MobModule", "LuaSourceContainer"))
    return shell
end
mockClock += 1
runService.RenderStepped:Fire()
assert(kaiStatus.text == "Kai Guy appearance: active (local only)")
assert(lastShell.Parent == workspace.CurrentCamera and shellScript.destroyed, "shell is local and source code is removed")
assert(kaiCharacter:FindFirstChild("Head").LocalTransparencyModifier == 1 and originalFace.Transparency == 1)
local shellHead = lastShell:FindFirstChild("Head")
assert(shellHead.Anchored and not shellHead.CanCollide and not shellHead.CanTouch and not shellHead.CanQuery)
local late = kaiCharacter:Add(node("NewHat", "Part"))
late.LocalTransparencyModifier = 0.4
kaiCharacter.DescendantAdded:Fire(late)
assert(late.LocalTransparencyModifier == 1, "new clothing is hidden locally")
local tool = kaiCharacter:Add(node("Sword", "Tool"))
local handle = tool:Add(node("Handle", "Part"))
handle.LocalTransparencyModifier = 0.6
kaiCharacter.DescendantAdded:Fire(handle)
assert(handle.LocalTransparencyModifier == 0.6, "equipped tools remain visible")
kaiToggle(false)
assert(lastShell.destroyed and kaiCharacter:FindFirstChild("Head").LocalTransparencyModifier == 0.25)
assert(late.LocalTransparencyModifier == 0.4 and originalFace.Transparency == 0.3, "disable restores originals")
local r15Character = appearanceCharacter(Enum.HumanoidRigType.R15)
player.Character = r15Character
kaiToggle(true)
mockClock += 1
runService.RenderStepped:Fire()
assert(kaiStatus.text == "Kai Guy appearance: R6 character required")
assert(r15Character:FindFirstChild("Head").LocalTransparencyModifier == 0.25)
player.Character = kaiCharacter
mockClock += 1
runService.RenderStepped:Fire()
local oldShell = lastShell
assert(kaiStatus.text == "Kai Guy appearance: active (local only)")
local nextCharacter = appearanceCharacter(Enum.HumanoidRigType.R6)
player.Character = nextCharacter
mockClock += 1
runService.RenderStepped:Fire()
assert(oldShell.destroyed and lastShell ~= oldShell and kaiCharacter:FindFirstChild("Head").LocalTransparencyModifier == 0.25, "respawn restores and rebuilds")
kaiToggle(false)
assert(nextCharacter:FindFirstChild("Head").LocalTransparencyModifier == 0.25)
-- The NPC outfit finder is read-only and uses shared live asset IDs.
local kaiShirt = source:Add(node("Clothing", "Shirt"))
kaiShirt.ShirtTemplate = "http://www.roblox.com/asset/?id=836903658"
local kaiPants = source:Add(node("Clothing", "Pants"))
kaiPants.PantsTemplate = "rbxassetid://731578592"
local kaiMesh = source:Add(node("Headband", "SpecialMesh"))
kaiMesh.MeshId = "rbxassetid://20407184"
local armorTemplates = storage:Add(node("Armors", "Folder"))
local kaiGi = armorTemplates:Add(node("Martial Kai Gi", "Model"))
local giShirt = kaiGi:Add(node("Clothing", "Shirt"))
giShirt.ShirtTemplate = "rbxassetid://836903658"
local giPants = kaiGi:Add(node("Clothing", "Pants"))
giPants.PantsTemplate = "http://www.roblox.com/asset/?id=731578592"
local helmetTemplates = storage:Add(node("Helmets", "Folder"))
local band = helmetTemplates:Add(node("Martial Headband", "Model"))
local bandMesh = band:Add(node("Mesh", "SpecialMesh"))
bandMesh.MeshId = "http://www.roblox.com/asset/?id=20407184"
local ownedArmor = player:Add(node("Armors", "Folder"))
local giItem = ownedArmor:Add(node("Martial Kai Gi", "BoolValue"))
local finderToggle = controls["NPC Outfit Finder"].config.Callback
local finderSearch = controls["Search Outfit Character"].config.Callback
local finderSelect = controls["Outfit Character"].config.Callback
local armorMatch = labels["Armor matches: --"]
local helmetMatch = labels["Helmet matches: --"]
local finderStatus = labels["Outfit finder: disabled | no changes made"]
finderToggle(true)
finderSearch("kai guy")
assert(#controls["Outfit Character"].options == 1 and controls["Outfit Character"].options[1] == "Enemy: Kai Guy")
finderSelect({"Enemy: Kai Guy"})
assert(armorMatch.text == "Armor matches: Martial Kai Gi [owned]")
assert(helmetMatch.text == "Helmet matches: Martial Headband [not found]")
assert(finderStatus.text == "Outfit finder: shared assets only | no changes made")
local vanityStats = player:Add(node("CharacterStats", "Folder"))
local vanityArmor = vanityStats:Add(node("VanityArmor", "StringValue"))
vanityArmor.Value = "Old Armor"
local vanityHelmet = vanityStats:Add(node("VanityHelmet", "StringValue"))
vanityHelmet.Value = "Old Helmet"
local vanityAccessories = player:Add(node("VanityAccessories", "Folder"))
for i = 1, 5 do vanityAccessories:Add(node(tostring(i), "StringValue")) end
local ownedHelmets = player:Add(node("Helmets", "Folder"))
local helmetItem = ownedHelmets:Add(node("Martial Headband", "BoolValue"))
local ownedAccessories = player:Add(node("Accessories", "Folder"))
local accessoryTemplates = storage:Add(node("Accessories", "Folder"))
local scarfRef = accessoryTemplates:Add(node("Winter Scarf", "Model"))
local scarfMesh = scarfRef:Add(node("Mesh", "SpecialMesh"))
scarfMesh.MeshId = "rbxassetid://99856331"
local kaiScarf = source:Add(node("Scarf", "SpecialMesh"))
kaiScarf.MeshId = scarfMesh.MeshId
local scarfItem = ownedAccessories:Add(node("Winter Scarf", "BoolValue"))
controls["Refresh Outfit Finder"].config.Callback()
finderSearch("kai guy")
finderSelect({"Enemy: Kai Guy"})
local armorRemote = replacementRemotes:Add(node("Armor", "RemoteEvent"))
local equipCalls = {}
function armorRemote:FireServer(slot, item, options)
    table.insert(equipCalls, {slot, item, options})
    if slot == 1 then vanityArmor.Value = item.Name
    elseif slot == 0 then vanityHelmet.Value = item.Name
    elseif slot == 3 then vanityAccessories:FindFirstChild("1").Value = item.Name end
end
local equipOutfit = controls["Equip Matched Vanity (Confirm Twice)"].config.Callback
local equipStatus = labels["Outfit vanity: select an outfit"]
local threadsBefore = #task.threads
equipOutfit()
assert(#task.threads == threadsBefore and #equipCalls == 0 and equipStatus.text:find("Preview:", 1, true), "first press only previews")
assert(equipStatus.text:find("Martial Kai Gi", 1, true) and equipStatus.text:find("Martial Headband", 1, true) and equipStatus.text:find("Winter Scarf", 1, true))
equipOutfit()
local equipThread = task.threads[#task.threads]
assert(#task.threads == threadsBefore + 1)
assert(task.step(equipThread) == 0.1 and #equipCalls == 1)
assert(task.step(equipThread) == 0.1 and #equipCalls == 2)
assert(task.step(equipThread) == 0.1 and #equipCalls == 3)
task.step(equipThread)
assert(equipStatus.text == "Outfit vanity: confirmed 3 / 3 changes")
assert(equipCalls[1][1] == 1 and equipCalls[1][2] == giItem and equipCalls[2][1] == 0 and equipCalls[2][2] == helmetItem and equipCalls[3][1] == 3 and equipCalls[3][2] == scarfItem)
for _, call in ipairs(equipCalls) do assert(call[3].V == true and call[3].F == false, "requests must target vanity mode") end
-- Requests with no replicated acknowledgement stop the sequence.
vanityArmor.Value, vanityHelmet.Value = "Old Armor", "Old Helmet"
vanityAccessories:FindFirstChild("1").Value = ""
function armorRemote:FireServer(slot, item, options) table.insert(equipCalls, {slot, item, options}) end
local beforeReject = #equipCalls
equipOutfit()
equipOutfit()
local rejected = task.threads[#task.threads]
task.step(rejected)
mockClock += 4
task.step(rejected)
assert(#equipCalls == beforeReject + 1 and equipStatus.text:find("unconfirmed; stopped", 1, true), "unacknowledged requests must stop")
-- Changing the selection during an unconfirmed request cancels remaining work.
equipOutfit()
equipOutfit()
local cancelled = task.threads[#task.threads]
local beforeCancel = #equipCalls
task.step(cancelled)
finderSearch("not found")
task.step(cancelled)
assert(#equipCalls == beforeCancel + 1 and equipStatus.text:find("cancelled", 1, true), "selection change should cancel follow-up requests")
finderSearch("kai guy")
finderSelect({"Enemy: Kai Guy"})
-- A changed selection invalidates a preview without sending anything.
equipOutfit()
finderSearch("nonexistent")
local beforeInvalid = #equipCalls
equipOutfit()
assert(#equipCalls == beforeInvalid and equipStatus.text == "Outfit vanity: select an outfit first")
local gui = player:Add(node("PlayerGui", "PlayerGui"))
local screen = gui:Add(node("ScreenGui", "ScreenGui"))
local stylist = screen:Add(node("Character", "Frame"))
controls["Open Capillus Stylist"].config.Callback()
assert(stylist.Visible == true, "Capillus button must open the live character UI")
finderSearch("nonexistent")
assert(controls["Outfit Character"].options[1] == "No Results")
finderToggle(false)
assert(armorMatch.text == "Armor matches: --" and finderStatus.text == "Outfit finder: disabled | no changes made")
-- Player lookups use replicated stats when available; requests are previewed
-- and confirmed individually, including Dyler's slot and RGB conventions.
local hairTemplates = storage:Add(node("Hairs", "Folder"))
local messy = hairTemplates:Add(node("MessyHair", "Accessory"))
local messyMesh = messy:Add(node("Mesh", "SpecialMesh"))
messyMesh.MeshId = "rbxassetid://77"
local faces = storage:Add(node("Faces", "Folder"))
local smile = faces:Add(node("Smile", "Decal"))
smile.Texture = "rbxassetid://880"
local other = node("Other", "Player")
other.Parent = players
local otherCharacter, otherFace = appearanceCharacter(Enum.HumanoidRigType.R6)
otherFace.Texture = smile.Texture
otherFace.Color3 = Color3.fromRGB(2, 4, 6)
other.Character = otherCharacter
local otherStats = other:Add(node("CharacterStats", "Folder"))
local function stat(parent, name, class, value)
    local item = parent:Add(node(name, class)); item.Value = value; return item
end
stat(otherStats, "Hair", "StringValue", "MessyHair")
stat(otherStats, "Face", "StringValue", "Smile")
local targetHairColor = Color3.fromRGB(200, 100, 50)
local targetSkin = Color3.fromRGB(220, 180, 140)
stat(otherStats, "HairColor", "Color3Value", targetHairColor)
stat(otherStats, "SkinColor", "Color3Value", targetSkin)
local targetArmor = stat(otherStats, "VanityArmor", "StringValue", "Martial Kai Gi")
local targetHelmet = stat(otherStats, "VanityHelmet", "StringValue", "Martial Headband")
local targetVanity = other:Add(node("VanityAccessories", "Folder"))
local targetSlot = stat(targetVanity, "1", "StringValue", "Winter Scarf")
local targetEquipped = other:Add(node("EquippedAccessories", "Folder"))
stat(targetEquipped, "1", "StringValue", "Other accessory")
local armorColor, helmetColor, scarfColor = Color3.fromRGB(12, 34, 56), Color3.fromRGB(23, 45, 67), Color3.fromRGB(34, 56, 78)
targetArmor:SetAttribute("Dye", armorColor); targetArmor:SetAttribute("TX", false)
targetHelmet:SetAttribute("Dye", helmetColor); targetHelmet:SetAttribute("TX", true)
targetSlot:SetAttribute("Dye", scarfColor); targetSlot:SetAttribute("TX", false)
local ownHair = stat(vanityStats, "Hair", "StringValue", "OldHair")
local ownFace = stat(vanityStats, "Face", "StringValue", "OldFace")
local ownHairColor = stat(vanityStats, "HairColor", "Color3Value", Color3.fromRGB(0, 0, 0))
local ownSkin = stat(vanityStats, "SkinColor", "Color3Value", Color3.fromRGB(1, 2, 3))
vanityArmor.Value, vanityHelmet.Value = "Martial Kai Gi", "Martial Headband"
local ownSlot = vanityAccessories:FindFirstChild("1")
ownSlot.Value = "Winter Scarf"
players.members = {player, other}
local hairRemote = replacementRemotes:Add(node("Hair", "RemoteEvent"))
local dyeRemote = replacementRemotes:Add(node("Dye", "RemoteEvent"))
local hairCalls, dyeCalls = {}, {}
function hairRemote:FireServer(code, value)
    table.insert(hairCalls, {code, value})
    local item = ({[0] = ownHair, [1] = ownHairColor, [2] = ownFace, [3] = ownSkin})[code]
    assert(item, "unexpected Hair operation")
    item.Value = value
end
function dyeRemote:FireServer(code, value, tx)
    table.insert(dyeCalls, {code, value, tx})
    local item = ({[0] = vanityHelmet, [1] = vanityArmor, [2] = ownSlot, [3] = vanityAccessories:FindFirstChild("2")})[code]
    assert(item, "unexpected Dye slot")
    item:SetAttribute("Dye", value); item:SetAttribute("TX", tx)
end
finderToggle(true)
finderSearch("other")
assert(controls["Outfit Character"].options[1] == "Player: Other")
finderSelect({"Player: Other"})
assert(labels["Hair matches: --"].text:find("MessyHair", 1, true))
assert(labels["Face detail matches: --"].text:find("Face: Smile", 1, true))
assert(labels["Outfit colors: --"].text:find("220,180,140", 1, true))
assert(labels["Face tint: --"].text:find("RGB 2,4,6 (visual only", 1, true))
local callsBefore = #hairCalls + #dyeCalls
equipOutfit()
assert(#hairCalls + #dyeCalls == callsBefore and equipStatus.text:find("Dye Martial Kai Gi", 1, true), "preview contains dyes without sending")
assert(equipStatus.text:find("Hair: MessyHair", 1, true) and equipStatus.text:find("Face: Smile", 1, true))
dyeRemote.Name = "MissingDye"
equipOutfit()
assert(#hairCalls + #dyeCalls == callsBefore and equipStatus.text:find("Dye remote unavailable", 1, true), "all required remotes are checked before changes")
dyeRemote.Name = "Dye"
equipOutfit()
local appearanceThread = task.threads[#task.threads]
for i = 1, 7 do assert(task.step(appearanceThread) == 0.1) end
task.step(appearanceThread)
assert(equipStatus.text == "Outfit vanity: confirmed 7 / 7 changes")
assert(#hairCalls == 4 and #dyeCalls == 3)
assert(ownHair.Value == "MessyHair" and ownFace.Value == "Smile" and ownSkin.Value == targetSkin)
assert(dyeCalls[1][1] == 1 and dyeCalls[1][2] == armorColor and dyeCalls[1][3] == false)
assert(dyeCalls[2][1] == 0 and dyeCalls[2][2] == helmetColor and dyeCalls[2][3] == true)
assert(dyeCalls[3][1] == 2 and dyeCalls[3][2] == scarfColor)
assert(labels["Outfit dye colors: --"].text:find("Slot 1 Winter Scarf: RGB 34,56,78", 1, true))
-- Duplicate names must use the matching source and destination slots.
local targetSlot2 = stat(targetVanity, "2", "StringValue", "Winter Scarf")
local secondScarfColor = Color3.fromRGB(90, 80, 70)
targetSlot2:SetAttribute("Dye", secondScarfColor)
targetSlot2:SetAttribute("TX", false)
local ownSlot2 = vanityAccessories:FindFirstChild("2")
finderSelect({"Player: Other"})
local beforeAmbiguous = #dyeCalls
equipOutfit()
assert(#dyeCalls == beforeAmbiguous and equipStatus.text == "Outfit vanity: no new usable matches or appearance data missing", "missing duplicate destination must be skipped")
ownSlot2.Value = "Winter Scarf"
finderSelect({"Player: Other"})
equipOutfit()
assert(equipStatus.text:find("Winter Scarf (source slot 2): RGB 90,80,70", 1, true))
equipOutfit()
local duplicateThread = task.threads[#task.threads]
assert(task.step(duplicateThread) == 0.1)
task.step(duplicateThread)
assert(dyeCalls[#dyeCalls][1] == 3 and ownSlot2:GetAttribute("Dye") == secondScarfColor, "second duplicate uses second destination slot")
assert(ownSlot:GetAttribute("Dye") == scarfColor, "first duplicate's dye remains unchanged")
-- A one-unit RGB difference is a real change, not a match.
local offByOne = Color3.fromRGB(13, 34, 56)
targetArmor:SetAttribute("Dye", offByOne)
equipOutfit(); equipOutfit()
local oneUnitThread = task.threads[#task.threads]
assert(task.step(oneUnitThread) == 0.1)
task.step(oneUnitThread)
assert(dyeCalls[#dyeCalls][1] == 1 and vanityArmor:GetAttribute("Dye") == offByOne)
-- Source respawning after preview invalidates it before any request.
ownHair.Value = "OldHair"
equipOutfit()
local beforeStale = #hairCalls + #dyeCalls
other.Character = appearanceCharacter(Enum.HumanoidRigType.R6)
equipOutfit()
assert(#hairCalls + #dyeCalls == beforeStale and equipStatus.text == "Outfit vanity: source changed; preview again")
-- When a selected player's source had no dye, use Dyler's remove form.
other.Character = otherCharacter
targetArmor:SetAttribute("Dye", nil)
ownHair.Value = "MessyHair"
equipOutfit(); equipOutfit()
local removeThread = task.threads[#task.threads]
assert(task.step(removeThread) == 0.1)
task.step(removeThread)
assert(dyeCalls[#dyeCalls][1] == 1 and dyeCalls[#dyeCalls][2] == nil and vanityArmor:GetAttribute("Dye") == nil)
finderToggle(false)
-- NPC face/hair fallbacks are explicitly name estimates, not pixel matching.
local npcHead = source:Add(node("Head", "Part"))
npcHead.Color = Color3.fromRGB(120, 140, 160)
local npcFace = npcHead:Add(node("SmilingFace", "Decal"))
npcFace.Texture = "rbxassetid://999999"
local namedFace = faces:Add(node("Smiling", "Decal"))
namedFace.Texture = "rbxassetid://42"
local namedHair = source:Add(node("MessyHairStyle", "Accessory"))
local namedHandle = namedHair:Add(node("Handle", "Part"))
namedHandle.Color = Color3.fromRGB(10, 20, 30)
local namedMesh = namedHandle:Add(node("Mesh", "SpecialMesh"))
namedMesh.MeshId, namedMesh.TextureId, namedMesh.VertexColor = "rbxassetid://99999", "rbxassetid://44", vector(0.5, 1, 1)
kaiShirt.Color3 = Color3.fromRGB(31, 41, 51)
local npcBand = npcHead:Add(node("Band", "Part"))
npcBand.Color = Color3.fromRGB(61, 71, 81)
local npcBandMesh = npcBand:Add(node("Mesh", "SpecialMesh"))
npcBandMesh.MeshId, npcBandMesh.TextureId = "rbxassetid://20407184", "rbxassetid://44"
finderToggle(true)
finderSearch("kai guy")
finderSelect({"Enemy: Kai Guy"})
assert(labels["Hair matches: --"].text:find("name estimate", 1, true))
assert(labels["Face detail matches: --"].text:find("name estimate", 1, true))
assert(labels["Outfit colors: --"].text:find("120,140,160", 1, true))
ownHair.Value = "OldHair"
equipOutfit()
assert(equipStatus.text:find("Dye Martial Kai Gi: RGB 31,41,51 (shirt tint estimate)", 1, true))
assert(equipStatus.text:find("Dye Martial Headband: RGB 61,71,81 (part tint estimate)", 1, true))
assert(equipStatus.text:find("Hair: MessyHair (name estimate)", 1, true))
assert(equipStatus.text:find("HairColor: RGB 5,20,30", 1, true), "textured hair tint includes vertex color")
assert(equipStatus.text:find("Face: Smiling (name estimate)", 1, true))
equipOutfit()
local npcThread = task.threads[#task.threads]
for i = 1, 6 do assert(task.step(npcThread) == 0.1) end
task.step(npcThread)
assert(equipStatus.text == "Outfit vanity: confirmed 6 / 6 changes")
assert(dyeCalls[#dyeCalls][1] == 0 and dyeCalls[#dyeCalls][3] == true, "textured NPC helmet should retain texture mode")
finderToggle(false)
local function checkFaceCopy()
local function stat(parent, name, class, value)
    local item = parent:FindFirstChild(name) or parent:Add(node(name, class))
    item.Value = value
    return item
end
local mobsFolder = workspace:FindFirstChild("Mobs")
local templateMobs = storage:FindFirstChild("Mobs")
local faces = storage:FindFirstChild("Faces")
local vanityStats = player:FindFirstChild("CharacterStats")
local remotes = storage:FindFirstChild("Remotes")
local armorRemote = remotes:FindFirstChild("Armor")
local dyeRemote = remotes:FindFirstChild("Dye")
local hairRemote = remotes:FindFirstChild("Hair")
local finderToggle = controls["NPC Outfit Finder"].config.Callback
local finderSearch = controls["Search Outfit Character"].config.Callback
local finderSelect = controls["Outfit Character"].config.Callback
local equipStatus = labels["Outfit vanity: select an outfit"]
local other = players.members[2]
local otherStats = other:FindFirstChild("CharacterStats")
-- Face copying: live NPC layers, empty brows, current Capillus operation
-- numbers, independent failure handling and legacy full-face fallback.
local faceDetails = storage:Add(node("FaceDetails", "Folder"))
local eyesFolder = faceDetails:Add(node("Eyes", "Folder"))
local mouthFolder = faceDetails:Add(node("Mouth", "Folder"))
local browsFolder = faceDetails:Add(node("Brows", "Folder"))
local function faceAsset(folder, name, id)
    local item = folder:Add(node(name, "Decal")); item.Texture = id; return item
end
faceAsset(eyesFolder, "Normal", "rbxassetid://110")
faceAsset(eyesFolder, "Fearless", "rbxassetid://111")
faceAsset(mouthFolder, "Smile", "rbxassetid://120")
faceAsset(mouthFolder, "Hate", "rbxassetid://121")
faceAsset(browsFolder, "Good", "rbxassetid://130")
faceAsset(browsFolder, "None", "")
faceAsset(faces, "Hey", "rbxassetid://21635489")
local liveEnemy = mobsFolder:Add(node("Explorer", "Model"))
local liveHead = liveEnemy:Add(node("Head", "Part"))
faceAsset(liveHead, "EyesLayer", "https://www.roblox.com/asset/?id=111")
faceAsset(liveHead, "MouthLayer", "rbxassetid://121")
local legacy = templateMobs:Add(node("Legacy Example", "Model"))
local legacyHead = legacy:Add(node("Head", "Part"))
faceAsset(legacyHead, "Hey", "rbxassetid://21635489")
local ownEyes = stat(vanityStats, "Eyes", "StringValue", "OldEyes")
local ownMouth = stat(vanityStats, "Mouth", "StringValue", "OldMouth")
local ownBrows = stat(vanityStats, "Brows", "StringValue", "OldBrows")
local detailCalls = {}
local rejectEyes = false
function hairRemote:FireServer(code, value)
    table.insert(detailCalls, {code, value})
    local item = ({[4] = ownEyes, [5] = ownMouth, [6] = ownBrows})[code]
    assert(item, "face-only button must not send unrelated operations")
    if code ~= 4 or not rejectEyes then item.Value = value end
end
local faceOnly = controls["Copy Face Only (Confirm Twice)"].config.Callback
finderToggle(true)
finderSearch("explorer")
assert(controls["Outfit Character"].options[1] == "Live enemy: Explorer #1", "live enemy must be separately selectable")
finderSelect({"Live enemy: Explorer #1"})
local detailText = labels["Face detail matches: --"].text
assert(detailText:find("Eyes: Fearless", 1, true) and detailText:find("Mouth: Hate", 1, true) and detailText:find("Brows: None", 1, true))
local beforeDetails = #detailCalls
faceOnly()
assert(#detailCalls == beforeDetails and equipStatus.text:find("Eyes: Fearless", 1, true), "face preview must not send")
-- Face-only does not require the equipment or dye remotes.
armorRemote.Name, dyeRemote.Name = "MissingArmor", "MissingDye"
faceOnly()
local detailThread = task.threads[#task.threads]
for i = 1, 3 do assert(task.step(detailThread) == 0.1) end
task.step(detailThread)
assert(equipStatus.text == "Outfit vanity: confirmed 3 / 3 changes")
assert(detailCalls[1][1] == 4 and detailCalls[1][2] == "Fearless")
assert(detailCalls[2][1] == 5 and detailCalls[2][2] == "Hate")
assert(detailCalls[3][1] == 6 and detailCalls[3][2] == "None")
assert(ownEyes.Value == "Fearless" and ownMouth.Value == "Hate" and ownBrows.Value == "None")
-- An unconfirmed eye must not prevent the mouth and brows from being tried.
ownEyes.Value, ownMouth.Value, ownBrows.Value = "OldEyes", "OldMouth", "OldBrows"
rejectEyes = true
local detailBeforeReject = #detailCalls
faceOnly(); faceOnly()
local faceRejectThread = task.threads[#task.threads]
assert(task.step(faceRejectThread) == 0.1)
mockClock += 4
assert(task.step(faceRejectThread) == 0.1)
assert(task.step(faceRejectThread) == 0.1)
task.step(faceRejectThread)
assert(#detailCalls == detailBeforeReject + 3 and ownMouth.Value == "Hate" and ownBrows.Value == "None")
assert(equipStatus.text == "Outfit vanity: face unconfirmed: Eyes")
rejectEyes = false
armorRemote.Name, dyeRemote.Name = "Armor", "Dye"
-- Legacy full-face Hey gets a clearly labelled modern approximation when
-- all three current FaceDetails choices are available.
finderSearch("legacy example")
finderSelect({"Enemy: Legacy Example"})
local legacyText = labels["Face detail matches: --"].text
assert(legacyText:find("Eyes: Normal", 1, true) and legacyText:find("Mouth: Smile", 1, true) and legacyText:find("Brows: Good", 1, true) and legacyText:find("legacy face estimate", 1, true))
faceOnly()
assert(equipStatus.text:find("legacy face estimate", 1, true))
faceOnly()
local legacyThread = task.threads[#task.threads]
for i = 1, 3 do assert(task.step(legacyThread) == 0.1) end
task.step(legacyThread)
assert(ownEyes.Value == "Normal" and ownMouth.Value == "Smile" and ownBrows.Value == "Good")
-- Replicated player detail values take precedence over a legacy face decal.
stat(otherStats, "Eyes", "StringValue", "Fearless")
stat(otherStats, "Mouth", "StringValue", "Hate")
stat(otherStats, "Brows", "StringValue", "None")
finderSearch("other")
finderSelect({"Player: Other"})
local playerFace = labels["Face detail matches: --"].text
assert(playerFace:find("Eyes: Fearless", 1, true) and playerFace:find("Mouth: Hate", 1, true) and playerFace:find("Brows: None", 1, true) and not playerFace:find("Face: Smile", 1, true))
faceOnly(); faceOnly()
local playerFaceThread = task.threads[#task.threads]
for i = 1, 3 do assert(task.step(playerFaceThread) == 0.1) end
task.step(playerFaceThread)
assert(ownEyes.Value == "Fearless" and ownMouth.Value == "Hate" and ownBrows.Value == "None")
-- The combined button attempts the three face fields before a rejected vanity request.
ownEyes.Value, ownMouth.Value, ownBrows.Value = "OldEyes", "OldMouth", "OldBrows"
local ownArmor = vanityStats:FindFirstChild("VanityArmor")
ownArmor.Value = "Old Armor"
local equipOutfit = controls["Equip Matched Vanity (Confirm Twice)"].config.Callback
local localArmorCalls = 0
function armorRemote:FireServer() localArmorCalls += 1 end
rejectEyes = true
equipOutfit(); equipOutfit()
local partial = task.threads[#task.threads]
assert(task.step(partial) == 0.1)
mockClock += 4
assert(task.step(partial) == 0.1)
assert(task.step(partial) == 0.1)
task.step(partial)
assert(localArmorCalls == 0 and equipStatus.text:find("remaining changes skipped", 1, true), "unconfirmed face must not silently proceed to gear")
rejectEyes = false
ownEyes.Value, ownMouth.Value, ownBrows.Value = "OldEyes", "OldMouth", "OldBrows"
equipOutfit(); equipOutfit()
local combined = task.threads[#task.threads]
for i = 1, 4 do assert(task.step(combined) == 0.1) end
mockClock += 4
task.step(combined)
assert(ownEyes.Value == "Fearless" and ownMouth.Value == "Hate" and ownBrows.Value == "None", "face changes should not be blocked by later vanity failure")
assert(equipStatus.text:find("unconfirmed; stopped", 1, true))
-- A despawned live source cannot be applied from a stale preview.
finderSearch("explorer")
finderSelect({"Live enemy: Explorer #1"})
ownEyes.Value = "OldEyes"
faceOnly()
local beforeDespawn = #detailCalls
liveEnemy.Parent = nil
faceOnly()
assert(#detailCalls == beforeDespawn and equipStatus.text == "Outfit vanity: source unavailable; refresh list")
finderToggle(false)
end
checkFaceCopy()

do
    local toggle = controls["Keep Agility and Jumps at 99"].config.Callback
    local status = labels["Agility/Jumps 99: off (client-side)"]
    toggle(true)
    local first = task.threads[#task.threads]
    assert(task.step(first) == 0.1 and status.text:find("Agility unavailable", 1, true))
    local folder = player:Add(node("ArmorStats", "Folder"))
    local agility = folder:Add(node("Agility", "IntValue"))
    local jumps = folder:Add(node("Jumps", "NumberValue"))
    assert(task.step(first) == 0.1 and agility.Value == 99 and jumps.Value == 99)
    agility.Value, jumps.Value = 3, 7
    assert(task.step(first) == 0.1 and agility.Value == 99 and jumps.Value == 99)
    jumps.ClassName = "StringValue"
    agility.Value = 2
    assert(task.step(first) == 0.1 and agility.Value == 99 and status.text:find("Jumps unavailable", 1, true))
    jumps.ClassName = "NumberValue"
    folder.Name = "OldArmorStats"
    local replacement = player:Add(node("ArmorStats", "Folder"))
    local newAgility = replacement:Add(node("Agility", "IntValue"))
    local newJumps = replacement:Add(node("Jumps", "IntValue"))
    assert(task.step(first) == 0.1 and newAgility.Value == 99 and newJumps.Value == 99)
    toggle(false)
    newAgility.Value = 5
    toggle(true)
    local second = task.threads[#task.threads]
    task.step(first)
    assert(newAgility.Value == 5, "stale worker must not resume after re-enabling")
    assert(task.step(second) == 0.1 and newAgility.Value == 99)
    toggle(false)
    newJumps.Value = 4
    task.step(second)
    assert(newJumps.Value == 4 and newAgility.Value == 99, "disable stops writes without restoring old values")
end
do
    local questStatus = labels["Quests: snapshot list; acceptance is server-controlled"]
    local selectQuest = controls["Quest List"].config.Callback
    local single = controls["Accept Selected Quest"].config.Callback
    local all = controls["Accept All Quests (Confirm Twice / Cancel)"].config.Callback
    local refresh = controls["Refresh Quest List from Game"].config.Callback
    local list = controls["Quest List"].config.Options
    assert(table.find(list, "Booksmart") and table.find(list, "Bounty: Bigfish") and table.find(list, "Let's Fly"))
    single()
    assert(questStatus.text == "Quests: select a quest first")
    selectQuest({"First Impressions"})
    single()
    assert(questStatus.text == "Quests: player quest folder unavailable")
    local folder = player:Add(node("Quests", "Folder"))
    single()
    assert(questStatus.text == "Quests: QuestStart remote unavailable")
    local module = storage:Add(node("QuestModule", "ModuleScript"))
    module.mockModule = {Dictionary = {Alpha = {}, Beta = {}, Gamma = {}}}
    refresh()
    task.step(task.threads[#task.threads])
    assert(#controls["Quest List"].options == 3)
    local liveRemotes = storage:FindFirstChild("Remotes")
    local remote = liveRemotes:Add(node("QuestStart", "RemoteEvent"))
    local calls = {}
    function remote:FireServer(name)
        table.insert(calls, name)
        if name == "Alpha" then folder:Add(node(name, "BoolValue")) end
    end
    selectQuest({"Alpha"})
    single()
    local worker = task.threads[#task.threads]
    assert(task.step(worker) == 0.5 and calls[1] == "Alpha")
    assert(task.step(worker) == 1.5)
    task.step(worker)
    assert(questStatus.text:find("1 sent, 1 present, 0 unconfirmed", 1, true))
    single()
    assert(questStatus.text:find("already in your quest folder", 1, true))
    all()
    assert(#calls == 1 and questStatus.text:find("preview 2 missing", 1, true))
    all()
    local batch = task.threads[#task.threads]
    assert(task.step(batch) == 0.5 and calls[2] == "Beta")
    all() -- cancel after first send
    task.step(batch)
    assert(#calls == 2 and questStatus.text:find("cancelled; 1 sent, 0 present, 1 unconfirmed", 1, true))
    all(); mockClock += 31; all()
    assert(#calls == 2 and questStatus.text:find("preview", 1, true), "expired preview must not send")
    all()
    local batch2 = task.threads[#task.threads]
    assert(task.step(batch2) == 0.5 and calls[3] == "Beta")
    remote.Name = "OldQuestStart"
    task.step(batch2)
    assert(questStatus.text:find("remote changed; stopped", 1, true) == nil, "completion waits briefly for replication")
    task.step(batch2)
    assert(questStatus.text:find("remote changed; stopped", 1, true) and #calls == 3)
    remote.Name = "QuestStart"
    module.mockModule = nil
    refresh(); task.step(task.threads[#task.threads])
    assert(questStatus.text:find("keeping current list", 1, true) and #controls["Quest List"].options == 3)
    remote.ClassName = "RemoteFunction"
    selectQuest({"Beta"}); single()
    assert(questStatus.text:find("remote unavailable", 1, true), "wrong remote class must be rejected")
    remote.ClassName = "RemoteEvent"
    function remote:FireServer() error("simulated failure") end
    single(); task.step(task.threads[#task.threads])
    assert(questStatus.text:find("request failed; stopped; 0 sent", 1, true))
    function remote:FireServer(name) table.insert(calls, name) end
    all(); all()
    local replacedFolder = task.threads[#task.threads]
    assert(task.step(replacedFolder) == 0.5)
    folder.Name = "OldQuests"
    player:Add(node("Quests", "Folder"))
    assert(task.step(replacedFolder) == 1.5)
    task.step(replacedFolder)
    assert(questStatus.text:find("quest folder changed; stopped", 1, true))
end
do
    local helper = storage:Add(node("PlayerHelper", "ModuleScript"))
    local technique, manaCost = "Cuckoo Rush", 10
    helper.mockModule = {GetTechniqueForPlayer = function() return technique end, GetManaCost = function() return manaCost end}
    local char = node("KnifeCharacter", "Model")
    local hum = char:Add(node("Humanoid", "Humanoid")); hum.Health = 100
    local animator = hum:Add(node("Animator", "Animator")); animator.AnimationPlayed = event()
    local knife = char:Add(node("Kitchen Knife", "Tool")); knife.Activated = event()
    knife:SetAttribute("ForcedTechnique", true); knife:SetAttribute("Technique", "Cuckoo Rush")
    local slash = knife:Add(node("Slash", "RemoteEvent"))
    local animation = knife:Add(node("Slash1", "Animation")); animation.AnimationId = "rbxassetid://12345"
    local stats = player:Add(node("PlayerStats", "Folder"))
    local mana = stats:Add(node("Mana", "NumberValue")); mana.Value = 100
    player.Character = char
    local calls = {}
    function slash:FireServer(code) table.insert(calls, code) end
    local toggle = controls["Auto Cuckoo Rush on Judgement Highlight (Experimental)"].config.Callback
    local label = labels["Cuckoo Rush highlight: off"]
    local diagnostics = labels["Cuckoo diagnostics: swings 0 | highlights 0 | requests 0"]
    local issueLabel = labels["Cuckoo last issue: --"]
    local manaLabel = labels["Cuckoo mana: --"]
    local testOnce = controls["Test Cuckoo Rush Request Once"].config.Callback
    local fallback = controls["Cuckoo Rush Start on Basic Swing (Fallback)"].config.Callback
    local remotes = storage:FindFirstChild("Remotes")
    local effect = remotes:Add(node("ClientEffect", "RemoteFunction")); effect.OnClientEvent = event()
    toggle(true)
    local loadHelper, monitor = task.threads[#task.threads-1], task.threads[#task.threads]
    task.step(loadHelper)
    assert(task.step(monitor) == 0.2 and label.text:find("remote unavailable", 1, true))
    local before = #task.threads
    knife.Activated:Fire(); animator.AnimationPlayed:Fire({Animation = animation})
    effect.OnClientEvent:Fire("JudgementHighlight")
    assert(#calls == 0 and #task.threads == before, "swings and wrong remote types must not start loop")
    assert(diagnostics.text == "Cuckoo diagnostics: swings 1 | highlights 0 | requests 0")
    effect.ClassName = "UnreliableRemoteEvent"
    assert(task.step(monitor) == 0.2 and label.text:find("waiting for JudgementHighlight", 1, true))
    effect.OnClientEvent:Fire("Judgement Highlight")
    effect.OnClientEvent:Fire("OtherEffect")
    assert(#task.threads == before, "only the exact event name should start the loop")
    effect.OnClientEvent:Fire("JudgementHighlight", {})
    local worker = task.threads[#task.threads]
    effect.OnClientEvent:Fire("JudgementHighlight")
    assert(#task.threads == before + 1, "repeated effects must not create extra loops")
    assert(label.text:find("JudgementHighlight received", 1, true))
    assert(task.step(worker) == 0.12 and #calls == 0)
    assert(task.step(worker) == 0.75 and calls[1] == 3)
    assert(task.step(worker) == 0.75 and calls[2] == 3)
    assert(label.text:find("2 technique requests", 1, true))
    assert(diagnostics.text == "Cuckoo diagnostics: swings 1 | highlights 2 | requests 2")
    for _, code in ipairs(calls) do assert(code == 3, "helper must never send basic swings") end
    toggle(false)
    task.step(worker); task.step(monitor)
    local count, threads = #calls, #task.threads
    effect.OnClientEvent:Fire("JudgementHighlight")
    assert(#calls == count and #task.threads == threads and label.text == "Cuckoo Rush highlight: off")
    toggle(true)
    local helper2, monitor2 = task.threads[#task.threads-1], task.threads[#task.threads]
    task.step(helper2); task.step(monitor2)
    effect.OnClientEvent:Fire("JudgementHighlight")
    local lowMana = task.threads[#task.threads]
    assert(task.step(lowMana) == 0.12)
    mana.Value = 5
    assert(task.step(lowMana) == 0.5)
    assert(#calls == count and label.text:find("below estimated cost 10", 1, true))
    assert(issueLabel.text:find("mana 5 below estimated cost 10", 1, true) and manaLabel.text:find("5 | estimated secret cost: 10", 1, true))
    mana.Value = 100
    assert(task.step(lowMana) == 0.75 and #calls == count + 1, "loop must resume when mana returns")
    technique = "Different Technique"
    task.step(lowMana)
    assert(label.text:find("not Cuckoo Rush", 1, true))
    technique = "Cuckoo Rush"
    controls["Cuckoo Rush Repeat Seconds"].config.Callback("0.5")
    controls["Cuckoo Rush First Request Delay"].config.Callback("0.2")
    effect.OnClientEvent:Fire("JudgementHighlight")
    local stale = task.threads[#task.threads]
    assert(task.step(stale) == 0.2)
    knife.Parent = nil
    task.step(stale)
    assert(label.text:find("equip Kitchen Knife", 1, true))
    knife.Parent = char
    effect.OnClientEvent:Fire("JudgementHighlight")
    local replaced = task.threads[#task.threads]
    assert(task.step(replaced) == 0.2)
    slash.Name = "OldSlash"
    knife:Add(node("Slash", "RemoteEvent"))
    task.step(replaced)
    assert(label.text:find("remote changed", 1, true))
    -- Replacing the effect remote disconnects the old signal and accepts the
    -- regular RemoteEvent class too; stale callbacks are ignored immediately.
    effect.Name = "OldClientEffect"
    local replacement = remotes:Add(node("ClientEffect", "RemoteEvent")); replacement.OnClientEvent = event()
    local beforeReplace = #task.threads
    effect.OnClientEvent:Fire("JudgementHighlight")
    assert(#task.threads == beforeReplace, "stale effects cannot trigger before rescan")
    task.step(monitor2)
    effect.OnClientEvent:Fire("JudgementHighlight")
    assert(#task.threads == beforeReplace, "old effect listener must disconnect")
    toggle(false); task.step(monitor2)
    -- No helper or mana value: the effect still starts requests.
    helper.mockModule = nil; mana.Name = "OldMana"
    local newRemote = knife:FindFirstChild("Slash")
    function newRemote:FireServer(code) table.insert(calls, code) end
    toggle(true)
    local monitor3 = task.threads[#task.threads]
    task.step(task.threads[#task.threads-1]); task.step(monitor3)
    replacement.OnClientEvent:Fire("JudgementHighlight")
    local noHelper = task.threads[#task.threads]
    assert(task.step(noHelper) == 0.2)
    assert(task.step(noHelper) == 0.5 and calls[#calls] == 3)
    local newCharacter = node("Respawned", "Model")
    local newHumanoid = newCharacter:Add(node("Humanoid", "Humanoid")); newHumanoid.Health = 100
    local newKnife = newCharacter:Add(node("Kitchen Knife", "Tool")); newKnife.Activated = event()
    newKnife:SetAttribute("ForcedTechnique", true); newKnife:SetAttribute("Technique", "Cuckoo Rush")
    local respawnRemote = newKnife:Add(node("Slash", "RemoteEvent"))
    function respawnRemote:FireServer(code) table.insert(calls, code) end
    player.Character = newCharacter; player.CharacterAdded:Fire(newCharacter)
    assert(label.text:find("character changed", 1, true))
    task.step(noHelper)
    replacement.OnClientEvent:Fire("JudgementHighlight")
    local afterRespawn = task.threads[#task.threads]
    assert(task.step(afterRespawn) == 0.2 and task.step(afterRespawn) == 0.5 and calls[#calls] == 3)
    toggle(false)
    local lastCount = #calls
    toggle(true)
    local monitor4 = task.threads[#task.threads]
    task.step(afterRespawn); task.step(monitor3)
    assert(#calls == lastCount, "an old loop must not resume after a rapid re-enable")
    -- The separately enabled fallback starts only from an actual local tool
    -- activation, and still sends technique only; an effect cannot stack it.
    fallback(true)
    newKnife.Activated:Fire()
    local fallbackWorker = task.threads[#task.threads]
    local workerCount = #task.threads
    replacement.OnClientEvent:Fire("JudgementHighlight")
    assert(#task.threads == workerCount)
    assert(task.step(fallbackWorker) == 0.2)
    assert(task.step(fallbackWorker) == 0.5 and #calls == lastCount + 1 and calls[#calls] == 3)
    assert(diagnostics.text == "Cuckoo diagnostics: swings 1 | highlights 1 | requests 1")
    toggle(false); task.step(fallbackWorker); task.step(monitor4)
    local afterOff = #calls
    newKnife.Activated:Fire(); replacement.OnClientEvent:Fire("JudgementHighlight")
    assert(#calls == afterOff, "main toggle off must stop both triggers")
    fallback(false)
    testOnce()
    assert(#calls == afterOff and label.text:find("enable the main toggle", 1, true))
    -- Discounted mana costs must not be blocked by a fixed 10-mana threshold.
    helper.mockModule = {GetTechniqueForPlayer = function() return technique end, GetManaCost = function() return 5 end}
    mana.Name = "Mana"; mana.Value = 6
    toggle(true)
    local discountedHelper, discountedMonitor = task.threads[#task.threads-1], task.threads[#task.threads]
    task.step(discountedHelper); task.step(discountedMonitor)
    replacement.OnClientEvent:Fire("JudgementHighlight")
    local discounted = task.threads[#task.threads]
    assert(task.step(discounted) == 0.2 and task.step(discounted) == 0.5)
    assert(#calls == afterOff + 1 and manaLabel.text:find("6 | estimated secret cost: 5", 1, true))
    testOnce()
    assert(#calls == afterOff + 1 and label.text:find("loop running", 1, true))
    toggle(false); task.step(discounted); task.step(discountedMonitor)
    toggle(true)
    local testMonitor = task.threads[#task.threads]
    task.step(task.threads[#task.threads-1]); task.step(testMonitor)
    testOnce()
    assert(#calls == afterOff + 2 and label.text:find("one test request sent", 1, true))
    function respawnRemote:FireServer() error("simulated failure") end
    testOnce()
    assert(issueLabel.text:find("simulated failure", 1, true) and label.text:find("test request failed", 1, true))
    -- A broken local getter must be surfaced instead of failing silently.
    local oldFind = newCharacter.FindFirstChild
    newCharacter.FindFirstChild = function() error("simulated context failure") end
    replacement.OnClientEvent:Fire("JudgementHighlight")
    assert(issueLabel.text:find("trigger error", 1, true) and issueLabel.text:find("simulated context failure", 1, true))
    newCharacter.FindFirstChild = oldFind
    toggle(false); task.step(testMonitor)
    -- A helper can yield while looking up the cost; disabling must still stop
    -- a pending worker or one-shot test before it sends anything.
    function respawnRemote:FireServer(code) table.insert(calls, code) end
    helper.mockModule = {GetTechniqueForPlayer = function() return technique end, GetManaCost = function() task.wait(0.4); return 5 end}
    toggle(true)
    local yieldMonitor = task.threads[#task.threads]
    task.step(task.threads[#task.threads-1]); task.step(yieldMonitor)
    replacement.OnClientEvent:Fire("JudgementHighlight")
    local yieldingWorker = task.threads[#task.threads]
    assert(task.step(yieldingWorker) == 0.2 and task.step(yieldingWorker) == 0.4)
    local countBeforeDisable = #calls
    toggle(false); task.step(yieldingWorker); task.step(yieldMonitor)
    assert(#calls == countBeforeDisable and label.text == "Cuckoo Rush highlight: off")
    toggle(true)
    local yieldMonitor2 = task.threads[#task.threads]
    task.step(task.threads[#task.threads-1]); task.step(yieldMonitor2)
    local oneShot = coroutine.create(testOnce)
    assert(task.step(oneShot) == 0.4)
    toggle(false); task.step(oneShot); task.step(yieldMonitor2)
    assert(#calls == countBeforeDisable and label.text == "Cuckoo Rush highlight: off")
end
print("Roblox mock integration checks passed")
