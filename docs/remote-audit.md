# Reference remote and skill audit

Based on the user-supplied `Pilgrammed.txt` snapshot and the earlier `data/reference.json` remote catalogue. This is static evidence, not a live-game or server-handler audit. The export does not contain ServerScriptService. A client request, an item name, or a successful `FireServer` call does not prove that the server accepts it, that the caller owns the equipment, or that it causes damage. Names/classes and paths can change. Nothing here grants fake equipment.

## Remote catalogue

For each of the 80 recorded direct children of `ReplicatedStorage.Remotes`, the table shows its recorded class and **one** textual match, if found, in a sourced script/module. Calls found in ModuleScripts may run in different contexts; a same-named property is not absolute proof it resolves to this remote. Calls through aliases or dynamic indexing, server-only code, and event subscriptions may be missed. “No direct call found” does not mean unusable or unused. `FireClient` / `FireAllClients` are examples of server-to-client calls, not client attack methods; BindableEvents are not client/server remotes.

| Name | Snapshot class | Example direct call in export |
| --- | --- | --- |
| `Admin` | `RemoteEvent` | No direct call found |
| `AimPoll` | `UnreliableRemoteEvent` | `FireServer` in `StarterPlayer.StarterPlayerScripts.WorldScript:3929` (LocalScript) |
| `AntiThief` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.Mobs.Anti-Thief.Dialog:29` (ModuleScript) |
| `Armor` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.MainUIScript:993` (LocalScript) |
| `AttackWarning` | `RemoteEvent` | `FireAllClients` in `ReplicatedStorage.MobHelper:1548` (ModuleScript) |
| `Backpack` | `RemoteEvent` | No direct call found |
| `Bank` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Bank.LocalScript:54` (LocalScript) |
| `Block` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterCharacterScripts.ControlScript:1455` (LocalScript) |
| `Blood` | `UnreliableRemoteEvent` | `FireAllClients` in `ReplicatedStorage.Accessories.Bloody Tear.Module:45` (ModuleScript) |
| `Boat` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Boats.LocalScript:50` (LocalScript) |
| `BulletHole` | `RemoteEvent` | No direct call found |
| `Buy` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.MainUIScript:2875` (LocalScript) |
| `Cauldron` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Cauldron.LocalScript:222` (LocalScript) |
| `Chat` | `RemoteEvent` | `FireAllClients` in `ReplicatedStorage.Mobs.50 Bandits.MobModule:103` (ModuleScript) |
| `ClientEffect` | `UnreliableRemoteEvent` | `FireClient` in `ReplicatedStorage.Accessories.Outlaw Glasses.Module:16` (ModuleScript) |
| `CronoWin` | `RemoteEvent` | No direct call found |
| `DamageIndicator` | `UnreliableRemoteEvent` | `FireClient` in `ReplicatedStorage.Accessories.Supercritical Battery.Module:15` (ModuleScript) |
| `DrinkUp` | `UnreliableRemoteEvent` | `FireServer` in `StarterPlayer.StarterCharacterScripts.ControlScript:269` (LocalScript) |
| `Duel` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Duel.LocalScript:45` (LocalScript) |
| `Dye` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.ColorPicker.LocalScript:202` (LocalScript) |
| `Emote` | `RemoteEvent` | No direct call found |
| `Erase` | `RemoteEvent` | No direct call found |
| `ExplosionHole` | `UnreliableRemoteEvent` | `FireServer` in `ReplicatedStorage.Tools.Blacksword.LocalScript:6` (LocalScript) |
| `Flag` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.Tools.Magic Clipboard.LocalScript:81` (LocalScript) |
| `ForceZone` | `RemoteEvent` | `FireClient` in `ReplicatedStorage.Mobs.Kai Lazurai.MobModule:187` (ModuleScript) |
| `Forge` | `RemoteEvent` | No direct call found |
| `Gem` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Materials.LocalScript:204` (LocalScript) |
| `GetAim` | `RemoteFunction` | No direct call found |
| `GetMouse` | `RemoteFunction` | No direct call found |
| `GoldChest` | `RemoteFunction` | `InvokeServer` in `StarterPlayer.StarterPlayerScripts.WorldScript:3432` (LocalScript) |
| `Guild` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.GuildNotification.LocalScript:16` (LocalScript) |
| `GuildFilter` | `RemoteFunction` | No direct call found |
| `Hair` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Character.LocalScript:145` (LocalScript) |
| `HidePrompt` | `RemoteEvent` | No direct call found |
| `HitEffect` | `UnreliableRemoteEvent` | `FireAllClients` in `ReplicatedStorage.Modules.BloodModule:103` (ModuleScript) |
| `Hitmarker` | `UnreliableRemoteEvent` | No direct call found |
| `LevelUp` | `UnreliableRemoteEvent` | `FireClient` in `ReplicatedStorage.Modules.GuildsModule:134` (ModuleScript) |
| `LoadData` | `RemoteFunction` | No direct call found |
| `LoadedIn` | `RemoteEvent` | No direct call found |
| `Loadout` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.MainUIScript:1542` (LocalScript) |
| `Loot` | `RemoteEvent` | `FireClient` in `ReplicatedStorage.EquipmentHelper:279` (ModuleScript) |
| `Meal` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Meals.LocalScript:34` (LocalScript) |
| `Message` | `RemoteEvent` | `FireClient` in `ReplicatedStorage.Accessories.Evil Mana Squid.Module:38` (ModuleScript) |
| `Mirror` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Warp.LocalScript:121` (LocalScript) |
| `MobHealth` | `UnreliableRemoteEvent` | No direct call found |
| `Mount` | `UnreliableRemoteEvent` | No direct call found |
| `NewZone` | `BindableEvent` | No direct call found |
| `Notify` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Notification.LocalScript:41` (LocalScript) |
| `Parry` | `UnreliableRemoteEvent` | `FireAllClients` in `ReplicatedStorage.MobHelper:1078` (ModuleScript) |
| `Party` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Leaderboard.LeaderboardScript:131` (LocalScript) |
| `Pattern` | `RemoteEvent` | No direct call found |
| `PlrTouche` | `UnreliableRemoteEvent` | `FireServer` in `StarterPlayer.StarterPlayerScripts.WorldScript:3730` (LocalScript) |
| `PlrToucheOld` | `RemoteEvent` | No direct call found |
| `PrepareTool` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Backpack.BackpackScript:926` (LocalScript) |
| `QuestStart` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.Modules.CommonDialog:25` (ModuleScript) |
| `QuestUpdate` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterPlayerScripts.WorldScript:1587` (LocalScript) |
| `Reforge` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Backpack.BackpackScript:712` (LocalScript) |
| `RemoveVelocity` | `RemoteEvent` | No direct call found |
| `Request` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Requests.LocalScript:56` (LocalScript) |
| `ResetButton` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterCharacterScripts.ControlScript:2974` (LocalScript) |
| `Roll` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterCharacterScripts.ControlScript:1613` (LocalScript) |
| `SaveNotify` | `RemoteEvent` | No direct call found |
| `ScreenShake` | `UnreliableRemoteEvent` | `FireClient` in `ReplicatedStorage.Accessories.Heart of Love.Module:21` (ModuleScript) |
| `ScreenZoom` | `UnreliableRemoteEvent` | `FireAllClients` in `ReplicatedStorage.Mobs.Kai Lazurai.MobModule:1858` (ModuleScript) |
| `Sell` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Backpack.BackpackScript:718` (LocalScript) |
| `Settings` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Settings.SettingsScript:1364` (LocalScript) |
| `Skill` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Character.LocalScript:69` (LocalScript) |
| `SkillKey` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.MainUIScript:864` (LocalScript) |
| `SkillObtain` | `RemoteEvent` | `FireClient` in `ReplicatedStorage.QuestModule:2532` (ModuleScript) |
| `SkillServer` | `BindableEvent` | No direct call found |
| `SkillTree` | `RemoteEvent` | `FireServer` in `ReplicatedStorage.ScreenGui.Skills.LocalScript:86` (LocalScript) |
| `SoundFade` | `UnreliableRemoteEvent` | No direct call found |
| `SpeedBoost` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterCharacterScripts.ControlScript:394` (LocalScript) |
| `Storage` | `RemoteEvent` | No direct call found |
| `TechniqueObtain` | `RemoteEvent` | `FireClient` in `ReplicatedStorage.EquipmentHelper:314` (ModuleScript) |
| `Timer` | `RemoteEvent` | No direct call found |
| `Touche` | `RemoteEvent` | `FireServer` in `StarterPlayer.StarterPlayerScripts.WorldScript:3609` (LocalScript) |
| `Tween` | `UnreliableRemoteEvent` | `FireAllClients` in `ReplicatedStorage.UtilityModule:35` (ModuleScript) |
| `UpgradeItem` | `RemoteFunction` | `InvokeServer` in `ReplicatedStorage.ScreenGui.Backpack.BackpackScript:817` (LocalScript) |
| `UseData` | `RemoteFunction` | No direct call found |

## Skill snapshot

The snapshot has 20 direct entries in `ReplicatedStorage.Skills`. The following seven modules expose a `SkillFunction`: `Collector`, `Command`, `CreepyScream`, `Frostwalker`, `Reinforce`, `Tacet`, `TimeSkip`. That does not establish that a player owns or can activate them. The other snapshot entries are `Berrywraith`, `Cat`, `Climbmaster`, `Dashmaster`, `Fire`, `Ice`, `Jumpmaster`, `Kaimaster`, `Morline`, `Mushroom`, `Skeleton`, `Superhero`, `Vampire`; a `SkillFunction` was not found in their module source. This does not mean they are inactive: for example, Morline has a separate contextual Roll action in the supplied character controller.

Equipped accessories, helmets and armor may also contribute skill functions; these are not covered by the 20-entry skills list. `PlayerHelper.GetSkillNames` builds a list from live character skills and equipment. `ControlScript` and the skill prompt send `SkillKey(position, slot)` for ordinary skill input, with a separate payload while charging a bow. The server's dispatch and validation code was not exported, so slot names, ownership, cooldown, effects, and damage cannot be independently guaranteed.

## Useful controls already in this script

- `Block`: pulse-based auto parry; timing and non-parryable attacks remain server-dependent.
- `Roll`: normal and dive requests and the separate contextual experimental Morline dash; movement and server results are not guaranteed.
- `AttackWarning`: receive-only approximate warning display.
- `SkillKey`: manual aimed skill request to a nearby tagged mob, using an existing in-game slot; not a grant of any skill or accessory.
- `Bank`: existing deposit and withdrawal controls. Item purchase, sale, reforge, data and reset remotes can have persistent or destructive effects and are not mass-fired by this audit. The separate Quest Requests UI uses the observed `QuestStart(name)` pattern and offers a paced, explicitly confirmed bulk request; server eligibility and consequences are not established by the snapshot.

Other remotes are not automatically activated based on their names. For example, `PlrTouche` is used for projectile collision reporting; the reference does not establish that it is a general-purpose damage remote.
