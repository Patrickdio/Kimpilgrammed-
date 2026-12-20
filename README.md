# Kimpilgrammed-

A standalone Pilgrammed Luau utility with a read-only reference catalogue. `Kimpilgrammed.lua` contains the original UI and an embedded snapshot so it does not need local module loading at runtime. The script loads Rayfield from an external URL; running it executes code fetched from that URL.

## Reference data

The **Reference** tab searches names and Roblox classes from the two supplied binary model snapshots. Despite their `.txt` extensions, the source attachments are Roblox binary models. The catalogue records direct children of:

- `ReplicatedStorage`: Arrows, Accessories, Armors, Helmets, Materials, Tools, Techniques, Skills and Remotes.
- `Workspace`: NPCs and Map.

`data/reference.json` is the editable source of the embedded catalogue; it includes the source filenames and SHA-256 hashes. Repeated names are grouped by class with counts. The snapshots do not establish which entries are new or still available in a live server. They do not provide verified item stats, remote arguments or asset IDs here, so those are not inferred. Workspace names are the entries present in that particular capture, not an exhaustive map of the game.

The catalogue is informational. Gameplay controls use live objects instead of snapshot entries: arrows can be reloaded with **Refresh Arrows**, NPC dialog uses live `Workspace.NPCs` prompts and can be rescanned, and Bank/Roll/Block are resolved from live `ReplicatedStorage.Remotes` with their recorded classes checked. Missing folders or remotes do not block startup; looping controls wait for missing remotes to appear. The executor-specific features and external Rayfield dependency still need a compatible Roblox environment.

See [the remote and skill audit](docs/remote-audit.md) for snapshot remote names, observed calls, skill entries, and the limits of that evidence.

## NPC / player Outfit Finder

In Misc, enable **NPC Outfit Finder**, search, and choose an enemy template, a **Live enemy** in `Workspace.Mobs`, an NPC or another player with a loaded character. Refresh the list after spawns or player changes. Live enemies can have randomized facial details that are absent from their templates; select the specific live enemy to scan those details. For players, the finder uses replicated appearance and visible-equipment stats when available. For NPCs, it compares shared clothing, mesh and face texture IDs against the live catalogues. When there is no shared hair or face asset, it can suggest a name-based match; this is a heuristic, not image recognition. Some legacy whole-face decals, including Kai Guy's `Hey`, use an explicitly labelled approximation from the current eyes, mouth and brows catalogue; this is not the original face texture. If no usable clue exists it skips that feature rather than selecting an arbitrary one. Body color comes from the player's replicated skin stat or, for NPCs, the head color as an estimate. Results can be inaccurate or unavailable.

Press **Equip Matched Vanity (Confirm Twice)** once to preview changes and again to request them. The plan can include matched inventory vanity items, both hair colors, face/details and skin color, as well as Dyler RGB dye requests. The finder displays available player armor, helmet and accessory dye colors per source slot. It reads the visible vanity item first, falling back to the equipped item; matching accessory slots are mapped by index, or by a unique item name if indices differ. Ambiguous duplicate accessories are skipped rather than recoloring the wrong slot. RGB comparisons are made at 8-bit precision. If a matching source color or destination slot is unavailable, that dye is skipped.

For NPCs the helper estimates armor tint from the shirt and helmet/accessory tint from a matching part, including mesh vertex tint when available. Hair tint is also estimated from the visible hair part. NPC tints, texture modes and name-based matches can be wrong: they do **not** guarantee an exact visual copy. The face decal's RGB is displayed when available, but the supplied references do not show a server-supported face-tint request; the helper copies a supported face/detail selection and skin color, not a separate face tint. Dyes and customization may have costs or server restrictions; inspect the preview before confirming.

Use **Copy Face Only (Confirm Twice)** to preview and request just the selected face, eyes, mouth and brows without requiring equipment or dye remotes. The combined button attempts facial changes before other appearance or vanity requests. If a face field is unconfirmed, it still tries the other requested face fields, reports the unconfirmed ones, and skips remaining non-face changes.

**Changes may replace your current vanity, face, hair and dyes and are not automatically restored.** Save your current look using the game's Outfit UI first. Requests are sequential and wait for replicated state; they stop on rejection/timeout, a missing item or remote, a changed selection or a replaced match, except that facial fields are tried independently as described above. Earlier successful requests are not rolled back, and delayed server updates may still arrive after stopping. The server may reject requests or handle custom assets differently; a replicated value is not proof others see the result. Equipment requests use actual inventory entries and vanity mode, never generate items. This feature has not been tested in-game.

The snapshot's Kai Guy shirt and pants match **Martial Kai Gi**, its head mesh matches **Martial Headband**, its scarf mesh matches **Winter Scarf**, and its face texture matches **Hey**. Ownership and exact visual equivalence are not established by these shared assets. **Open Capillus Stylist** opens the game's character customization UI for manual changes when available.

## Quest requests

In Misc → **Quest Requests**, pick a quest from **Quest List** and press **Accept Selected Quest**. The list starts with 50 names from the supplied QuestModule snapshot, including four generated bounty names. **Refresh Quest List from Game** replaces it with names from the live `ReplicatedStorage.QuestModule.Dictionary` when the module can be loaded; otherwise the current list remains. The list is a catalogue, not a verified list of quests you currently qualify for.

**Accept All Quests (Confirm Twice / Cancel)** previews the number of listed quests not already in your `Quests` folder. Press it again within 30 seconds to request each still-missing quest, paced at 0.5 seconds. Press it during the batch to cancel future requests; already sent requests cannot be undone. The helper skips quest entries already present, including completed ones. It stops if the quest folder or remote changes. The status reports sent requests and entries observed in your replicated quest folder, not guaranteed server approval; delayed entries may appear after the final count.

These controls send the `QuestStart` name argument used by NPC dialogs. They do not bypass server checks or prove eligibility: prerequisites, distance, quest limits, exclusive story choices, repeatable quest rules and current game changes may cause rejections or unexpected progression. **Bulk requests can permanently affect story or quest progress; review the list before confirming.** The controls do not complete or update objectives and have not been tested in-game.

## Master Auto-Shoot

In Combat, **Master Auto-Shoot** uses the existing NPC, Player, Cursor or Body aiming mode with the equipped supported weapon. It preserves the bow request and arrow selection, and also supports guns (`Type = Gun` with a `Shoot` RemoteEvent), staffs (`Type = Staff` with an `Event` RemoteEvent), and the throwable launchers Blowpipe, Glue Mittens and Throwing Glove. The latter use the currently selected `ClientGameData.Throwable` ammunition; select it in the game's UI first. Guns and staffs do not require an arrow. Unknown tools and remotes of the wrong class are skipped rather than sent a guessed payload.

The gun and staff requests repeat at most once every 0.05 seconds and throwable requests at most once every 0.06 seconds, matching the supplied clients' loop intervals; bows retain their existing behavior. Automatic guns/staffs receive a best-effort stop request when the target is lost, the weapon changes, or the toggle is disabled. Aiming at a player can attack that player; select an appropriate mode before enabling. The existing target selection does not guarantee line of sight or account for projectile travel.

These are client requests based on the exported weapon modules, not a guarantee that every aimed weapon or variant is supported. Ammunition, mana, reloads, cooldowns, range and server validation still apply; the helper doesn't automatically reload or supply ammunition, and rapid fire may consume resources. Some weapons may require their normal activation, animations or additional state. No live-game verification has been performed.

## CooldownRemover character markers

The Misc **CooldownRemover** toggle locally removes direct character children named `Cooldown`, `ClientCooldown`, `Rolled`, `Morline`, `Dive`, `ExplosionCooldown`, `SwordCooldown`, `GunCooldown`, `CurseCooldown`, `ShieldCooldown`, `RogueCooldown`, `SummonerCooldown`, or `Detected`. It also checks direct children of the local Player for `CurseCooldown`, `ShieldCooldown`, and `RogueCooldown`, which the supplied code places there. It does not remove matching names from other players, nested objects, or the separate Statuses folder. It handles duplicate markers and a replaced character; turning it off stops removal but does not restore objects.

These are client-side removals; the server may retain its own state, reject actions, or recreate markers. Removing `Detected` does not establish that enemy AI has lost track of you. `Rolled`, `Morline`, `Dive`, `Detected` and the various cooldowns can serve different purposes, so removal may also disrupt abilities or other mechanics. This change has not been tested in-game.

## Soaked water request (experimental)

In Misc, **Keep Soaked (Experimental)** is off by default. While enabled, it sends the live `DrinkUp` remote every two seconds when the character is alive. The supplied game client sends this request once when entering water; it also changes its own swimming state separately. The helper does not create a fake status, change swimming state, or teleport into water. It reports requests sent and whether a `Soaked` status is visible in the player's live Statuses folder. A visible status might have another source, and sending a request does not prove the server accepted it.

The server handler is absent from the supplied reference, so whether `DrinkUp` applies or refreshes Soaked while out of water, whether it validates water, and any side effects are unknown. It could cause unwanted effects, including damage; it does not guarantee protection from drowning. The request is unreliable and may be lost. Turn the toggle off to stop future requests; an effect already applied may remain until the game removes it. This is untested in-game.

## Agility and Jumps

In Misc, turn on **Keep Agility and Jumps at 99** under Armor Stats Editor. It checks `Player.ArmorStats.Agility` and `Jumps` every 0.1 seconds and sets each available numeric value to 99 on your client. Missing or replaced fields are retried; the status label reports missing fields or failed writes. Turning it off stops the loop but does not restore the earlier values; they remain locally until the game changes them.

These are client-side writes, not confirmed server-side stat changes. The server may use its own values or correct movement, and actual movement and extra jumps are not guaranteed. Effective agility can also be modified by game buffs or equipment. This toggle has not been tested in-game.

## Kai Guy local appearance

In the Misc tab, enable **Kai Guy Appearance (Local, R6)** to display a visual copy of the live `ReplicatedStorage.Mobs.Kai Guy` model over your character. This uses the current Kai Guy model, not `Kai GuyOld`. It keeps your real character and physics, locally hides its body and accessories, and leaves equipped tools visible. Turn it off to remove the copy and restore the previous local transparency values. The helper rebuilds on respawn and hides newly added appearance parts.

Only your client is changed: other players are not expected to see it, and it does not grant equipment or abilities. The helper requires an R6 avatar and the live model to be available and cloneable. It follows your R6 body parts, so accessory placement and unusual scales or camera behavior can differ from the original NPC. It does not convert R15 to R6, and has not been tested in-game.

## Sandevistan local visual helper

In the Combat tab, enable **Sandevistan Local FX**, equip Storm Boots through the game, and use your usual roll control. The helper watches for a short, fast displacement while the local accessory slots show Storm Boots, then creates a temporary cyan tint and a non-colliding afterimage. **Preview Sandevistan Local FX** shows the visual without requiring boots. Disabling the helper disconnects the movement listener and removes its active visuals.

The **Sandevistan Local FX** toggle alone does not send a Roll request, change movement, grant invulnerability, or slow other players. The tint and afterimage are **local-only**; other players may see the game's own dash if the server accepts it, but not these effects. The detection is approximate: it can miss short dashes or low-frame-rate movement and may also trigger on other sudden movement. A locally faked accessory slot can trigger the visuals but does not establish server ownership of Storm Boots. The effects have not been verified in a live game.

**Sandevistan Morline (Experimental)** is a separate, off-by-default toggle. With Local FX enabled, Storm Boots equipped and the Morline skill present in `CharacterSkills`, a detected dash searches live, non-friendly tagged mobs near the straight line between the observed start and end positions. It chooses the first eligible mob along that path using its primary-part position and an eight-stud local search radius (the supplied Morline client uses six studs). This only widens candidate detection, not the server's hit range. The helper then sends one Roll remote request with `Morline`, a Humanoid target and path data; it uses a three-second local cooldown. It does not target players or reproduce the original Morline animation, windup, or special hurtbox checks. Turning Local FX off stops detection, even if the experimental toggle remains on.

A sent request is **not confirmation of damage**. The server may reject the combined action, validate position, equipment or cooldown differently, or handle it in other ways. Fast movement from another source may be mistaken for a dash; the helper can miss short or laggy dashes and targets with unusual hurtboxes. Using the separate roll-spam controls at the same time may interfere. Test cautiously in game; the combined action has not been verified there.

## Kai Dodges

Enable **Kai Dodges** in Combat. It only plays when a combat trigger happens (or when the test button is pressed), not continuously. It listens for: (1) the kind-2 `Parry` event identifying your current character, (2) a matching parry animation played on your character as a fallback, and (3) a nearby delayed `AttackWarning` area. No Rally skill or `RallyMana` is required. Parry signals observed within 0.25 seconds of each other are paired to reduce duplicates; parries during a dodge coalesce into one follow-up.

The warning trigger uses the supplied `MobHelper.CreateHitbox` protocol: position, radius and delay. It schedules the dodge approximately 0.15 seconds before the hitbox is due and checks that you are still inside its radius. Warnings more than 12 studs outside the radius when received are ignored; warnings while the dodge is busy are not queued. The broadcast does not identify a target, so it can trigger for an attack that would miss or not damage you. Other attacks do not necessarily send warnings. Timing and distance are estimates, affected by latency, and do not prove a hit is imminent.

The parry animation fallback recognizes the `MobHelper` Parry, Parry2 and StrongParry assets and an equipped tool's Parry asset. Animations may not replicate or be played for every parry, while the parry remote may be lost. A matching animation used for another purpose can also trigger the dodge, and the short deduplication window can merge separate quick parries. Character, Animator and remote replacement are handled; disabling disconnects listeners and cancels pending warnings.

The helper plays one of the two `Kai GuyOld` dodge animations found in the supplied reference (`8796287850` or `8796290290`) at 1.6× speed, with dark afterimages. It uses `Action4` priority because the reference plays the normal parry animation at `Action3`, which could cover the old lower-priority dodge. A strong parry or another `Action4` track may still blend with it. The animation stops naturally, with a 2.5-second watchdog, and is cleaned up on disable or respawn. The reference character uses an R6 rig; these assets may not animate R15 correctly, and Roblox asset permissions or a missing Animator may prevent playback. There is no procedural fallback.

Enable Kai Dodges and press **Test Kai Dodge Animation** to request the same animation without a parry, movement burst, flash or afterimages. If the track stops with zero length, the status reports that it did not load; a successful animation request is not proof the asset visibly played. If the test works but a combat event does not trigger, its signal may not have been sent, received, replicated, or recognized. The parry listener accepts either a `RemoteEvent` or `UnreliableRemoteEvent`, but requires a type-2 event identifying your current character.

A one-time horizontal velocity of 50 studs/second is applied in the movement direction, or backward when stationary, preserving vertical velocity. Movement may cause falls or collisions and can be corrected by the server; disabling cannot undo momentum. The helper does not grant server-side i-frames or guarantee a dodge. Other animations may interfere, and visuals may only be visible locally. This change has not been tested in-game.

**Kai Dodge Flash** is on by default. It adds a brief local screen flash with a minimum 0.8-second interval; turn it off to disable flashes and immediately clear an active one. People sensitive to flashing visuals should leave this option off.

## Roll loop (God Mode)

The God Mode controls cycle the selected **Roll Variants** using a single worker: `Normal` calls the Roll remote without arguments, while `Dive` calls it with `{Dive = true}`. These payloads appear in the supplied StarterPlayer ControlScript; the normal client uses the dive payload for an airborne dive. They are requests, not proof that the server grants invincibility, and sending them does not reproduce the client's roll or dive movement. The Dive variant may be rejected or have other in-game effects depending on the server and character state. Select only `Normal` if you do not want Dive requests. Selecting nothing pauses the loop.

The delay input accepts 0.05–5 seconds. The legacy Kiramisu+Dancer preset uses 0.32 seconds and takes precedence if both toggles are enabled; it does not check for equipment. Turning off one toggle leaves the loop running if the other is on. The storm-boot and Morline actions require contextual movement or hit data and are not included. Server validation, cooldowns, latency and attacks that bypass dodge can still cause damage; continuous invincibility is not guaranteed.

### IFrame Half-Timing Roll (Experimental)

This separate, off-by-default toggle tries a normal `Roll` remote request without checking for Kiramisu or Dancer. It then polls direct `IFrame` BoolValues on your character every 0.05 seconds. For each newly observed marker with a numeric `Length` attribute between 0.05 and 5 seconds, it requests another normal roll at approximately half that length from when the marker was first observed. It sends at most one half-window request per marker, limits requests to at least 0.1 seconds apart, and retries a seed request once per second when no usable marker is pending. A missing character, dead Humanoid or missing Roll remote pauses requests. It does not create, extend or delete any IFrames, equip items, or reproduce normal roll movement.

**This is an unverified timing experiment, not a replacement for the equipment interaction.** IFrames from parries or other sources can trigger it too; the code cannot tell what created a marker or how much time was already left when first observed. Replication, late attributes, polling, server validation and short-lived or local-only markers can cause missed or late requests. A sent request does not confirm a successful roll or invulnerability, and some attacks bypass ordinary i-frames. The server's Roll handler and the complete Kiramisu effect were not available in the reference. This has not been tested in-game.

While this mode is enabled, the two fixed-delay God Mode loops are paused to avoid overlapping requests. If either remains enabled when this mode is turned off, that fixed-delay loop resumes; turn those toggles off too if you want all roll requests to stop. This experimental mode always requests a normal roll and ignores the Roll Variants selection.

## Auto Parry timing

Auto Parry repeatedly sends block and release commands; it does not detect an incoming attack. **Parry Hold** is the base time between press and release (0.01–1 second), and **Parry Gap** is the delay before the next press (0.03–1 second). The defaults are 0.01 and 0.05 seconds. Changes apply to subsequent waits, and disabling Auto Parry sends a release.

**Auto Parry Ping Adjustment** is on by default. Once per second it samples `Player:GetNetworkPing()` and smooths the estimate (75% previous sample, 25% new sample). As an experimental heuristic, the next hold is the base hold plus 25% of the smoothed ping, with the extra capped at 0.12 seconds and the total capped at 1 second. The gap is unchanged. If the ping is unavailable or invalid, it immediately falls back to the base timings. Disable the adjustment toggle to use the base timings regardless of ping; the timing label shows the next applied hold.

This heuristic is not a proven ping compensation strategy: longer holds can reduce how often new parry attempts occur. Ping alone cannot synchronize a pulse to an attack, and latency, server-side timing and non-parryable attacks mean this cannot guarantee or necessarily improve a parry. Test and tune in game; scheduler/frame timing also limits precision.

## Updating the snapshot

To regenerate from newer Roblox binary exports, install the optional Python packages `zstandard` and `lz4`, then run:

```sh
python3 -m pip install zstandard lz4
python3 tools/import_models.py \
  --replicated-storage 'path/to/ReplicatedStorage Pilgrammed.txt' \
  --workspace 'path/to/Pilgrammed Workspace.txt'
python3 tools/embed_reference.py
```

The importer reads names, classes and hierarchy only; it does not execute or import scripts from the models. It fails if the expected roots or folders are missing rather than silently producing a partial catalogue. To change a category manually, edit `data/reference.json` and rerun `tools/embed_reference.py`; update `FOLDERS` in the importer when adding source folders. The script between the generated markers should not be edited directly.

## Checks

```sh
python3 -m unittest discover -s tests -v
python3 tools/embed_reference.py --check
# With the Luau CLI installed:
luau-compile Kimpilgrammed.lua >/dev/null
cat tests/mock_roblox_prefix.luau Kimpilgrammed.lua tests/mock_roblox_suffix.luau > /tmp/kimpilgrammed-test.luau
luau /tmp/kimpilgrammed-test.luau
```

The mock integration checks cover snapshot lookup, missing and reappearing data, NPC selection and status-listener cleanup. They are not an in-game test.
