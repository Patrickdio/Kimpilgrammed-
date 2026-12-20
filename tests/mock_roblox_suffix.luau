-- These assertions run after the real script in the same lexical scope.
for _, name in ipairs({"Aimed Skill (Experimental)", "Fall Collision (Experimental)", "Kitchen Knife (Experimental)", "Attack Warning Assistant"}) do
    assert(not sections[name], "removed combat section must not be created: " .. name)
end
for _, name in ipairs({"Use Aimed Skill on Nearest Mob", "Aimed Skill Slot", "Enable Fall Collision Experiment", "Fall Collision Burst", "Auto Cuckoo Rush on Judgement Highlight (Experimental)", "Test Cuckoo Rush Request Once", "Cuckoo Rush Start on Basic Swing (Fallback)", "Cuckoo Rush Repeat Seconds", "Cuckoo Rush First Request Delay", "Attack Warning Assistant"}) do
    assert(not controls[name], "removed combat control must not be created: " .. name)
end
assert(controls["Kai Dodges"] and not controls["Wesker Dodge"] and controls["Auto Parry"] and controls["NPC Outfit Finder"] and controls["God Mode"], "other controls must remain available")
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

-- Set up the character for status and dodge checks.
player.Character = fxCharacter
fxRoot.Position = vector(0, 0, 0)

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

-- Kai Dodges now combines the Kai GuyOld assets, movement and effects, triggered
-- by combat events, never by a continuous animation loop.
local weskerButton = controls["Kai Dodges"].config.Callback
local weskerLabel = labels["Kai Dodges: disabled"]
local ownAnimator = ownHumanoid:Add(node("Animator", "Animator"))
local playedTracks = {}
ownAnimator.AnimationPlayed = event()
function ownAnimator:LoadAnimation(animation)
    local track = {AnimationId = animation.AnimationId, Animation = animation, Stopped = event()}
    function track:Play(fade, weight, speed)
        self.played, self.speed = true, speed
        ownAnimator.AnimationPlayed:Fire(self)
    end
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
local previewDodge = controls["Test Kai Dodge Animation"].config.Callback
local beforeDisabledPreview = #playedTracks
previewDodge()
assert(#playedTracks == beforeDisabledPreview and weskerLabel.text == "Kai Dodges: enable the toggle before testing")
local trailStart = #task.delayed
weskerButton(true)
assert(weskerLabel.text == "Kai Dodges: enabled | awaiting combat trigger")
local parry = node("Parry", "UnreliableRemoteEvent")
parry.OnClientEvent = event()
remotes:Add(parry)
local secondRally = statuses:Add(node("RallyMana", "IntValue"))
oldRally.Value = 5
oldRally.Changed:Fire(5)
parry.OnClientEvent:Fire(nil, 1, false, fxCharacter)
parry.OnClientEvent:Fire(nil, 2, false, node("OtherCharacter", "Model"))
parry.OnClientEvent:Fire(nil, 2, false, nil)
assert(#task.delayed == trailStart, "statuses and foreign or non-kind-2 parries cannot trigger")
oldRally.Name, secondRally.Name = "OldRally", "OtherRally"
assert(not player:FindFirstChild("SkillTree") and not statuses:FindFirstChild("RallyMana"), "test must not supply Rally")
-- Preview works without a parry and does not move the player or flash.
local previousVelocity = fxRoot.AssemblyLinearVelocity
local previewCreated = #createdInstances
fxRoot.Anchored = true
previewDodge()
local previewTrack = playedTracks[#playedTracks]
assert(previewTrack.played and previewTrack.Priority == Enum.AnimationPriority.Action4 and weskerLabel.text == "Kai Dodges: test animation requested | no movement")
assert(fxRoot.AssemblyLinearVelocity == previousVelocity and #createdInstances == previewCreated + 1, "preview must not move or create visual effects")
previewDodge()
assert(playedTracks[#playedTracks] == previewTrack, "busy preview does not queue")
previewTrack.Stopped:Fire()
fxRoot.Anchored = false
trailStart = #task.delayed
local createdBeforeDodge = #createdInstances
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
local firstTrack = playedTracks[#playedTracks]
assert(firstTrack.played and firstTrack.speed == 1.6 and firstTrack.Priority == Enum.AnimationPriority.Action4)
assert(firstTrack.AnimationId == "rbxassetid://8796287850" or firstTrack.AnimationId == "rbxassetid://8796290290", "must use Kai GuyOld dodge assets")
assert(r6Joint.C0 == initialC0, "must not modify Motor6D poses")
local weskerFlash = createdInstances[createdBeforeDodge + 2]
assert(weskerFlash.Name == "KimpilKaiDodgeFlash" and weskerFlash.Parent == lighting)
controls["Kai Dodge Flash"].config.Callback(false)
assert(weskerFlash.destroyed, "disabling flashes removes active flash")
controls["Kai Dodge Flash"].config.Callback(true)
assert(fxRoot.AssemblyLinearVelocity.X == 50 and fxRoot.AssemblyLinearVelocity.Y == -4 and fxRoot.AssemblyLinearVelocity.Z == 0)
assert(#task.delayed == trailStart + 10, "watchdog, flash, and eight trail frames")
task.delayed[trailStart + 3]()
local weskerFolder = createdInstances[#createdInstances]
assert(weskerFolder.Name == "KimpilKaiDodgeAfterimage" and weskerFolder.Parent == workspace.CurrentCamera)
assert(clonedParts[#clonedParts].Anchored and not clonedParts[#clonedParts].CanCollide)
local delayedCount = #task.delayed
oldRally.Value = 9
oldRally.Changed:Fire(9)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == delayedCount, "parries while animating should be coalesced")
firstTrack.Stopped:Fire()
assert(firstTrack.destroyed and #task.delayed == delayedCount + 9, "completion starts one queued animation")
local secondTrack = playedTracks[#playedTracks]
task.delayed[delayedCount + 1]()
assert(secondTrack.stopped and secondTrack.destroyed, "watchdog stops stalled animation")
controls["Kai Dodge Flash"].config.Callback(false)
ownHumanoid.RigType = Enum.HumanoidRigType.R15
ownHumanoid.MoveDirection = vector(0, 0, 0)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
local r15Track = playedTracks[#playedTracks]
assert(r15Track.played and fxRoot.AssemblyLinearVelocity.Z == 50 and fxRoot.AssemblyLinearVelocity.Y == -4, "R15 requests the same asset and backward fallback")
player.CharacterAdded:Fire(fxCharacter)
assert(r15Track.stopped and r15Track.destroyed and weskerFolder.destroyed, "respawn cleans up active animation and effects")
local afterRespawn = #task.delayed
oldRally.Value = 10
oldRally.Changed:Fire(10)
assert(#task.delayed == afterRespawn, "Rally changes never trigger")
parry.Name = "OldParry"
remotes.ChildRemoved:Fire(parry)
parry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterRespawn, "removed parry event must be disconnected")
local newParry = node("Parry", "RemoteEvent")
newParry.OnClientEvent = event()
remotes:Add(newParry)
newParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterRespawn + 9, "replacement regular RemoteEvent must reconnect")
task.delayed[afterRespawn + 1]()
remotes.Name = "OldRemotes"
storage.ChildRemoved:Fire(remotes)
local afterFolder = #task.delayed
newParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterFolder, "removed remote folder must disconnect")
local replacementRemotes = storage:Add(node("Remotes", "Folder"))
local replacementParry = node("Parry", "UnreliableRemoteEvent")
replacementParry.OnClientEvent = event()
replacementRemotes:Add(replacementParry)
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterFolder + 9, "new remote folder must reconnect")
weskerButton(false)
local afterOff = #task.delayed
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(#task.delayed == afterOff, "disabled helper must disconnect parry listener")
-- Keep the shared templates folder for the appearance tests below.
local templateMobs = storage:Add(node("Mobs", "Folder"))
assert(not controls["Kai Thief Slash Prediction (experimental)"], "Thief predictor must be removed")
do
    local helper = storage:Add(node("MobHelper", "ModuleScript"))
    local parryAnimation = helper:Add(node("Parry", "Animation"))
    parryAnimation.AnimationId = "rbxassetid://123"
    local animation = node("copy", "Animation")
    animation.AnimationId = parryAnimation.AnimationId
    local incomingTrack = {Animation = animation}
    local warning = node("AttackWarning", "RemoteEvent")
    warning.OnClientEvent = event()
    replacementRemotes:Add(warning)
    weskerButton(true)
    local start = #playedTracks
    runService.Heartbeat:Fire(1)
    assert(#playedTracks == start, "no trigger means no animation")
    local other = node("other", "Animation")
    other.AnimationId = "rbxassetid://999"
    ownAnimator.AnimationPlayed:Fire({Animation = other})
    assert(#playedTracks == start, "unrelated animations cannot trigger")
    mockClock += 1
    ownAnimator.AnimationPlayed:Fire(incomingTrack)
    assert(#playedTracks == start + 1, "known parry animation triggers")
    replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
    playedTracks[#playedTracks].Stopped:Fire()
    assert(#playedTracks == start + 1, "remote and animation for one parry deduplicate")
    mockClock += 1
    replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
    ownAnimator.AnimationPlayed:Fire(incomingTrack)
    playedTracks[#playedTracks].Stopped:Fire()
    assert(#playedTracks == start + 2, "deduplicate in either order")
    mockClock += 1
    local tool = fxCharacter:Add(node("TestTool", "Tool"))
    local toolParry = tool:Add(node("Parry", "Animation"))
    toolParry.AnimationId = "rbxassetid://456"
    ownAnimator.AnimationPlayed:Fire({Animation = toolParry})
    assert(#playedTracks == start + 3, "equipped tool parry is a fallback trigger")
    playedTracks[#playedTracks].Stopped:Fire()
    local before = #task.delayed
    warning.OnClientEvent:Fire(vector(100, 0, 0), 5, 1)
    warning.OnClientEvent:Fire("bad", 5, 1)
    assert(#task.delayed == before, "distant and malformed warnings ignored")
    fxRoot.Position = vector(0, 0, 0)
    warning.OnClientEvent:Fire(vector(0, 0, 0), 5, 1)
    assert(#task.delayed == before + 1, "nearby warning schedules a trigger")
    task.delayed[before + 1]()
    assert(#playedTracks == start + 4, "warning triggers once inside its area")
    playedTracks[#playedTracks].Stopped:Fire()
    before = #task.delayed
    warning.OnClientEvent:Fire(vector(0, 0, 0), 5, 1)
    fxRoot.Position = vector(20, 0, 0)
    task.delayed[before + 1]()
    assert(#playedTracks == start + 4, "moving out cancels the warning")
    fxRoot.Position = vector(0, 0, 0)
    before = #task.delayed
    warning.OnClientEvent:Fire(vector(0, 0, 0), 5, 1)
    player.CharacterAdded:Fire(fxCharacter)
    task.delayed[before + 1]()
    assert(#playedTracks == start + 4, "respawn cancels old warning")
    before = #task.delayed
    warning.OnClientEvent:Fire(vector(0, 0, 0), 5, 1)
    warning.Name = "OldWarning"
    replacementRemotes.ChildRemoved:Fire(warning)
    task.delayed[before + 1]()
    assert(#playedTracks == start + 4, "removed warning remote cancels its pending trigger")
    warning = node("AttackWarning", "RemoteEvent")
    warning.OnClientEvent = event()
    replacementRemotes:Add(warning)
    before = #task.delayed
    warning.OnClientEvent:Fire(vector(0, 0, 0), 5, 1)
    assert(#task.delayed == before + 1, "replacement warning remote reconnects")
    weskerButton(false)
    task.delayed[before + 1]()
    ownAnimator.AnimationPlayed:Fire(incomingTrack)
    assert(#playedTracks == start + 4, "disable cancels warnings and animation listener")
end
-- Missing Animator and load errors should not apply movement or leave the
-- helper stuck; a later trigger can retry after the problem is resolved.
ownHumanoid.MoveDirection = vector(1, 0, 0)
weskerButton(true)
ownAnimator.ClassName = "MissingAnimator"
fxRoot.AssemblyLinearVelocity = vector(1, -4, 2)
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 1 and weskerLabel.text == "Kai Dodges: Kai GuyOld animation unavailable")
ownAnimator.ClassName = "Animator"
local loadAnimation = ownAnimator.LoadAnimation
function ownAnimator:LoadAnimation() error("asset load failure") end
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 1 and weskerLabel.text == "Kai Dodges: Kai GuyOld animation unavailable")
ownAnimator.LoadAnimation = loadAnimation
mockClock += 1
replacementParry.OnClientEvent:Fire(nil, 2, false, fxCharacter)
assert(fxRoot.AssemblyLinearVelocity.X == 50 and playedTracks[#playedTracks].played, "next trigger can retry")
playedTracks[#playedTracks].Length = 0
playedTracks[#playedTracks].Stopped:Fire()
assert(weskerLabel.text == "Kai Dodges: animation not loaded | check rig or asset access")
weskerButton(false)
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
-- The experimental water request uses the observed payload, not fake statuses.
do
    local toggle = controls["Keep Soaked (Experimental)"].config.Callback
    local label = labels["Soaked request: off"]
    local char = node("WaterTester", "Model")
    local human = char:Add(node("Humanoid", "Humanoid"))
    human.Health = 100
    player.Character = char
    toggle(true)
    local worker = task.threads[#task.threads]
    assert(task.step(worker) == 2 and label.text:find("DrinkUp unavailable", 1, true))
    local remote = storage:FindFirstChild("Remotes"):Add(node("DrinkUp", "RemoteEvent"))
    task.step(worker)
    assert(label.text:find("DrinkUp unavailable", 1, true), "wrong remote class must be rejected")
    remote.ClassName = "UnreliableRemoteEvent"
    local calls = {}
    function remote:FireServer(...) table.insert(calls, table.pack(...)) end
    local folder = player:FindFirstChild("Statuses")
    assert(not folder:FindFirstChild("Soaked"))
    task.step(worker)
    assert(#calls == 1 and calls[1].n == 0 and not folder:FindFirstChild("Soaked"), "send only observed payload, never fake a status")
    assert(label.text:find("Soaked not visible", 1, true))
    local soaked = folder:Add(node("Soaked", "IntValue"))
    soaked.Value = 4
    task.step(worker)
    assert(#calls == 2 and label.text:find("Soaked visible", 1, true) and soaked.Value == 4)
    human.Health = 0
    task.step(worker)
    assert(#calls == 2 and label.text:find("waiting for living character", 1, true))
    human.Health = 100
    toggle(false)
    assert(not soaked.destroyed and soaked.Value == 4)
    toggle(true)
    local nextWorker = task.threads[#task.threads]
    task.step(worker)
    assert(#calls == 2, "stale worker must not send after re-enable")
    task.step(nextWorker)
    assert(#calls == 3)
    function remote:FireServer() error("failed") end
    task.step(nextWorker)
    assert(label.text:find("request: failed", 1, true) and #calls == 3)
    toggle(false)
    task.step(nextWorker)
    assert(not soaked.destroyed, "disable must not remove an existing status")
end

-- The character-marker remover covers existing/new markers, player markers, and respawns.
do
    local toggle = controls["CooldownRemover"].config.Callback
    local oldCharacter = player.Character
    local char = node("Tester", "Model")
    player.Character = char
    local names = {"Cooldown", "ClientCooldown", "Rolled", "Morline", "Dive", "ExplosionCooldown", "SwordCooldown", "GunCooldown", "CurseCooldown", "ShieldCooldown", "RogueCooldown", "SummonerCooldown", "Detected"}
    local targets = {}
    for _, name in ipairs(names) do table.insert(targets, char:Add(node(name, "BoolValue"))) end
    local duplicate = char:Add(node("Detected", "BoolValue"))
    local keep = char:Add(node("Unrelated", "BoolValue"))
    local nested = char:Add(node("Nested", "Folder")):Add(node("Detected", "BoolValue"))
    local status = statuses:Add(node("SwordCooldown", "BoolValue"))
    local playerTargets = {}
    for _, name in ipairs({"CurseCooldown", "ShieldCooldown", "RogueCooldown"}) do
        table.insert(playerTargets, player:Add(node(name, "BoolValue")))
    end
    local playerDetected = player:Add(node("Detected", "BoolValue"))
    local otherCharacter = node("Other", "Model")
    local otherDetected = otherCharacter:Add(node("Detected", "BoolValue"))
    toggle(true)
    local first = task.threads[#task.threads]
    assert(task.step(first) == 0)
    for _, target in ipairs(targets) do assert(target.destroyed, target.Name .. " not removed") end
    for _, target in ipairs(playerTargets) do assert(target.destroyed, target.Name .. " player marker not removed") end
    assert(duplicate.destroyed and not keep.destroyed and not nested.destroyed and not status.destroyed and not playerDetected.destroyed and not otherDetected.destroyed)
    local newMarker = char:Add(node("GunCooldown", "BoolValue"))
    task.step(first)
    assert(newMarker.destroyed)
    local respawned = node("Tester", "Model")
    local respawnMarker = respawned:Add(node("SummonerCooldown", "BoolValue"))
    player.Character = respawned
    task.step(first)
    assert(respawnMarker.destroyed)
    toggle(false)
    local stoppedMarker = respawned:Add(node("Detected", "BoolValue"))
    task.step(first)
    assert(not stoppedMarker.destroyed)
    toggle(true)
    local stale = task.threads[#task.threads]
    toggle(false)
    toggle(true)
    local current = task.threads[#task.threads]
    task.step(stale)
    assert(not stoppedMarker.destroyed, "stale worker must not resume after rapid toggles")
    task.step(current)
    assert(stoppedMarker.destroyed)
    player.Character = nil
    task.step(current) -- Missing character is safe.
    toggle(false)
    task.step(current)
    player.Character = oldCharacter
end

-- Auto-Shoot uses each weapon client's distinct aiming and firing protocol.
do
    local toggle = controls["Master Auto-Shoot"].config.Callback
    local aiming = controls["Aiming Mode"].config.Callback
    local oldCharacter, oldGetMouse = player.Character, player.GetMouse
    local oldArrows = SelectedArrows
    local aim = vector(4, 5, 6)
    local mouse = {Hit = {Position = aim}}
    function player:GetMouse() return mouse end
    local function weapon(name, kind, remoteName, remoteClass, auto)
        local char = node("AutoShootCharacter", "Model")
        local tool = char:Add(node(name, "Tool"))
        if kind then tool:SetAttribute("Type", kind) end
        tool:SetAttribute("Auto", auto)
        local remote = tool:Add(node(remoteName, remoteClass))
        local calls = {}
        function remote:FireServer(...) table.insert(calls, table.pack(...)) end
        function remote:InvokeServer(...) table.insert(calls, table.pack(...)) end
        player.Character = char
        return tool, remote, calls, char
    end
    aiming({"Cursor"})
    SelectedArrows = {"Arrow"}
    ArrowIndex = 1
    local bow, _, bowCalls = weapon("Test Bow", "Bow", "Shoot", "RemoteFunction", false)
    toggle(true)
    local worker = task.threads[#task.threads]
    assert(task.step(worker) == 0 and #bowCalls == 1)
    assert(bowCalls[1].n == 4 and bowCalls[1][1] == aim and bowCalls[1][2] == "Arrow" and bowCalls[1][3] == true and bowCalls[1][4] == 1)
    local gun, _, gunCalls = weapon("Test Gun", "Gun", "Shoot", "RemoteEvent", true)
    assert(task.step(worker) == 0.05 and #gunCalls == 1)
    assert(gunCalls[1].n == 3 and gunCalls[1][1] == aim and gunCalls[1][2] == nil and gunCalls[1][3] == true)
    assert(task.step(worker) == 0.05 and gunCalls[2][3] == false)
    mouse.Hit.Position = nil
    assert(task.step(worker) == 0.05 and gunCalls[3].n == 1 and gunCalls[3][1] == false, "losing the target must release an automatic gun")
    mouse.Hit.Position = aim
    task.step(worker)
    assert(gunCalls[4][3] == true, "new hold must restart the first-shot flag")
    local staff, _, staffCalls = weapon("Test Staff", "Staff", "Event", "RemoteEvent", true)
    assert(task.step(worker) == 0.05 and gunCalls[5][1] == false)
    assert(staffCalls[1].n == 2 and staffCalls[1][1] == aim and staffCalls[1][2] == nil)
    toggle(false)
    assert(staffCalls[2].n == 1 and staffCalls[2][1] == false, "disable must immediately release auto staff")
    task.step(worker)
    assert(#staffCalls == 2)
    local data = storage:Add(node("ClientGameData", "ModuleScript"))
    data.mockModule = {Throwable = "Pebble"}
    local throwable, _, throwCalls = weapon("Blowpipe", nil, "Shoot", "RemoteEvent", false)
    toggle(true)
    local throwWorker = task.threads[#task.threads]
    assert(task.step(throwWorker) == 0.06 and throwCalls[1].n == 3 and throwCalls[1][1] == "Pebble" and throwCalls[1][2] == aim and throwCalls[1][3] == nil)
    data.mockModule.Throwable = nil
    task.step(throwWorker)
    assert(#throwCalls == 1 and CurrentTargetName == "Select throwable ammunition in game")
    local _, _, unsupportedCalls = weapon("Unknown", nil, "Shoot", "RemoteEvent", false)
    task.step(throwWorker)
    assert(#unsupportedCalls == 0 and CurrentTargetName == "Equip a supported ranged weapon")
    local _, _, wrongCalls = weapon("Wrong", "Gun", "Shoot", "Folder", false)
    task.step(throwWorker)
    assert(#wrongCalls == 0)
    -- Gun fire must not depend on the arrow selection and stale loops must not fire.
    SelectedArrows = {}
    local _, _, secondGunCalls = weapon("Other Gun", "Gun", "Shoot", "RemoteEvent", false)
    toggle(false)
    toggle(true)
    local current = task.threads[#task.threads]
    task.step(throwWorker)
    assert(#secondGunCalls == 0)
    task.step(current)
    assert(#secondGunCalls == 1 and secondGunCalls[1][3] == true)
    toggle(false)
    task.step(current)
    assert(#secondGunCalls == 1, "non-auto weapon has no release request")
    player.Character, player.GetMouse, SelectedArrows = oldCharacter, oldGetMouse, oldArrows
end

-- Half-IFrame timing observes markers rather than fabricating them or equipment.
do
    local toggle = controls["IFrame Half-Timing Roll (Experimental)"].config.Callback
    local label = labels["IFrame timing: disabled"]
    local oldCharacter = player.Character
    local char = node("TimingCharacter", "Model")
    local human = char:Add(node("Humanoid", "Humanoid"))
    human.Health = 100
    player.Character = char
    local remote = replacementRemotes:Add(node("Roll", "RemoteEvent"))
    local calls = {}
    function remote:FireServer(...) table.insert(calls, table.pack(...)) end
    controls["Roll Variants (Multi-Select)"].config.Callback({"Normal"})
    toggleRoll(true)
    local fixed = task.threads[#task.threads]
    toggle(true)
    local worker = task.threads[#task.threads]
    task.step(fixed)
    assert(#calls == 0, "adaptive mode must stop the existing fixed worker")
    assert(task.step(worker) == 0.05 and #calls == 1 and calls[1].n == 0)
    assert(label.text == "IFrame timing: roll requested; waiting for marker")
    local marker = char:Add(node("IFrame", "BoolValue"))
    marker:SetAttribute("Length", 0.4)
    mockClock += 0.05
    task.step(worker) -- first observation
    mockClock += 0.19
    task.step(worker)
    assert(#calls == 1, "must not fire before half the observed Length")
    mockClock += 0.02
    task.step(worker)
    assert(#calls == 2 and calls[2].n == 0 and label.text == "IFrame timing: half-window roll requested")
    mockClock += 0.3
    task.step(worker)
    assert(#calls == 2, "each marker is used only once")
    marker.Parent = nil
    table.remove(char.children, table.find(char.children, marker))
    mockClock += 0.8
    task.step(worker)
    assert(#calls == 3, "if no new marker is observed, the seed request is retried at most once per second")
    local missingLength = char:Add(node("IFrame", "BoolValue"))
    mockClock += 0.05
    task.step(worker)
    assert(#calls == 3)
    missingLength:SetAttribute("Length", 0.4)
    mockClock += 0.21
    task.step(worker)
    assert(#calls == 4, "late attributes use the observation time")
    remote.Name = "MissingRoll"
    mockClock += 2
    task.step(worker)
    assert(#calls == 4 and label.text == "IFrame timing: Roll remote unavailable")
    remote.Name = "Roll"
    human.Health = 0
    task.step(worker)
    assert(#calls == 4 and label.text == "IFrame timing: waiting for living character")
    local nextChar = node("Respawn", "Model")
    local nextHuman = nextChar:Add(node("Humanoid", "Humanoid"))
    nextHuman.Health = 100
    player.Character = nextChar
    task.step(worker)
    assert(#calls == 5, "respawn starts a fresh seed request")
    toggle(false)
    local resumed = task.threads[#task.threads]
    local before = #calls
    task.step(worker)
    assert(#calls == before and label.text == "IFrame timing: disabled")
    task.step(resumed)
    assert(#calls == before + 1, "fixed loop resumes if still toggled on")
    toggleRoll(false)
    task.step(resumed)
    toggle(true)
    local stale = task.threads[#task.threads]
    toggle(false)
    toggle(true)
    local latest = task.threads[#task.threads]
    local count = #calls
    task.step(stale)
    assert(#calls == count, "stale adaptive worker must stop")
    task.step(latest)
    assert(#calls == count + 1)
    toggle(false)
    task.step(latest)
    player.Character = oldCharacter
end

print("Roblox mock integration checks passed")
