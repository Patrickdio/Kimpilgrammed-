# Kimpilgrammed-

A standalone Pilgrammed Luau utility with a read-only reference catalogue. `Kimpilgrammed.lua` contains the original UI and an embedded snapshot so it does not need local module loading at runtime. The script loads Rayfield from an external URL; running it executes code fetched from that URL.

## Reference data

The **Reference** tab searches names and Roblox classes from the two supplied binary model snapshots. Despite their `.txt` extensions, the source attachments are Roblox binary models. The catalogue records direct children of:

- `ReplicatedStorage`: Arrows, Accessories, Armors, Helmets, Materials, Tools, Techniques, Skills and Remotes.
- `Workspace`: NPCs and Map.

`data/reference.json` is the editable source of the embedded catalogue; it includes the source filenames and SHA-256 hashes. Repeated names are grouped by class with counts. The snapshots do not establish which entries are new or still available in a live server. They do not provide verified item stats, remote arguments or asset IDs here, so those are not inferred. Workspace names are the entries present in that particular capture, not an exhaustive map of the game.

The catalogue is informational. Gameplay controls use live objects instead of snapshot entries: arrows can be reloaded with **Refresh Arrows**, NPC dialog uses live `Workspace.NPCs` prompts and can be rescanned, and Bank/Roll/Block are resolved from live `ReplicatedStorage.Remotes` with their recorded classes checked. Missing folders or remotes do not block startup; looping controls wait for missing remotes to appear. The executor-specific features and external Rayfield dependency still need a compatible Roblox environment.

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

## Attack Warning Assistant

Enable **Attack Warning Assistant** in the Combat tab to see an estimated countdown, horizontal distance from the warning centre, radius, and whether you are horizontally inside it. It listens to the live `ReplicatedStorage.Remotes.AttackWarning` event used by the supplied client script. It reconnects if the remote is replaced and stops listening when disabled.

This is a visual aid, not an automatic parry. It only sees attacks that send that event. The countdown starts when the client receives the event, so network delay can make impact happen sooner than shown. Horizontal distance is approximate: the event does not carry the hitbox's vertical rules or all server-side modifiers. The assistant does not guarantee a hit or safety.

## Wesker Dodge

Press **Wesker Dodge** in Combat to enable or disable the helper. It listens for newly added `RallyMana` statuses and observable increases to their duration, and for the game's kind-2 `Parry` event when it identifies the local character and the player has Rally in `SkillTree` or an active `RallyMana` status. The reference shows that a normal successful parry can apply Rally Mana and broadcast this event. The parry event can therefore trigger the animation even when a same-value status refresh produces no value-change signal. The status listener remains a fallback for other sources, including possible dodge-related Rally triggers. Ordinary status countdowns do not trigger it.

A best-effort 0.2-second cross-source match prevents a status update and parry event from causing two animations for the same action; two events of the same source remain distinct. This is heuristic: close unrelated events may be merged, delayed duplicates may both play, and the unreliable parry event may be lost. Several triggers while the animation is playing are coalesced into one follow-up. If an identical-value refresh occurs without a matching parry event, it remains undetectable. Existing statuses do not automatically trigger on enabling. Listeners handle status, remote and folder replacement and reset the pose on respawn or disable.

The helper plays one of the two `Kai GuyOld` dodge animations found in the supplied reference (`8796287850` or `8796290290`) at the source script's 1.6× speed, with dark afterimages. It no longer changes Motor6D poses manually. The animation stops naturally, with a 2.5-second watchdog, and is cleaned up on disable or respawn. The reference character uses an R6 rig; these assets may not animate R15 correctly, and Roblox asset permissions or a missing Animator may prevent playback. There is no procedural fallback. The result has not been tested in-game.

A one-time horizontal velocity of 50 studs/second is applied in the movement direction, or backward when stationary, preserving vertical velocity. Movement may cause falls or collisions and can be corrected by the server; disabling cannot undo momentum. It does not grant server-side i-frames or guarantee a dodge. Other animations may interfere, and visuals may only be visible locally.

**Wesker Thief Slash Prediction (experimental)** is off by default. Turn it on and enable Wesker Dodge to attempt a sideways movement using the Kai GuyOld animation when a nearby hostile Thief or Pro Thief plays an animation matching `Slash1`–`Slash3` in the replicated mob templates. The sensor checks a 12-stud horizontal and 8-stud vertical neighborhood and tries to anticipate impact from animation playback; it does not read actual weapon hitboxes. The reference's Thief attack creates a server-side radial hitbox, not a replicated sword hitbox. Animations may not replicate in time, attack range and timing vary, and this does not cover other enemies or all Thief attacks. Prediction can trigger even if the attack would have missed, can be late, and may overlap with status/parry triggers. Slides apply the same 50-stud/second movement burst and can send you into hazards. This is untested in-game; no evasion or i-frames are guaranteed. Disabling either the prediction or Wesker Dodge stops the sensor.

**Wesker Dodge Flash** is on by default. It adds a brief local screen flash with a minimum 0.8-second interval; turn it off to disable flashes and immediately clear an active one. People sensitive to flashing visuals should leave this option off.

## Kitchen Knife automatic Cuckoo Rush (experimental)

In Combat, equip **Kitchen Knife** and enable **Auto Cuckoo Rush on Judgement Highlight (Experimental)**. The helper listens to `ReplicatedStorage.Remotes.ClientEffect.OnClientEvent` for the exact effect name `JudgementHighlight`. The first matching event starts one technique-request loop; further matching events do not create additional loops. The references do not establish that an ordinary basic swing emits this effect. For a separate, opt-in alternative, enable **Cuckoo Rush Start on Basic Swing (Fallback)** as well: a real local Kitchen Knife activation then starts the same loop even if no highlight is received. The fallback does not synthesize a swing or a highlight. Disabling the fallback prevents future swing triggers but does not stop an already running loop; disable the main toggle to stop it.

The **Cuckoo diagnostics** label counts local swing inputs, received matching highlights and technique requests sent since the main toggle was enabled. A swing input is not proof the server accepted the swing, and a sent request is not proof the server accepted the technique. If highlights increase but requests remain zero, check **Cuckoo last issue** and **Cuckoo mana** for a blocker. **Test Cuckoo Rush Request Once** sends one explicit technique request while the main toggle is on and the loop is idle; it can trigger the normal flurry or consume mana, and a sent request is unconfirmed. If requests increase without an in-game technique, timing, cooldowns, mana or server validation may be responsible.

The helper sends **only technique requests**, not additional basic-swing requests. Turning the main toggle off stops future requests; it does not undo or cancel an action already sent. The loop also stops if the character dies, the weapon or character changes, or the weapon remote changes. If the live game helper provides a valid estimated cost for the secret slash, requests pause when replicated mana is below that estimate and resume when it recovers. Equipment and buffs can change the nominal 10 mana cost; when the estimate is unavailable, the helper does not impose an invented threshold and the server decides.

The first `Slash(3)` request is sent 0.12 seconds after the effect; subsequent requests default to 0.75 seconds apart. **Cuckoo Rush First Request Delay** and **Cuckoo Rush Repeat Seconds** adjust those timings. The status counts requests sent, not techniques accepted. The snapshot describes a lightspeed slash if Cuckoo Rush quickly follows a basic swing, costing 10 mana, and a normal flurry costing 30 mana. Sending the technique repeatedly might cancel a running flurry, fail server checks, or use the normal flurry instead of repeatedly activating the secret slash. It can consume mana and may move your character toward enemies.

The supplied `ZoneScript` handles the `JudgementHighlight` client effect by briefly highlighting the local character when flashing effects are enabled. The user observed the effect on the lightspeed attack rather than on an ordinary basic swing. The listener detects the event even when flashing effects are disabled. The snapshot's `ClientEffect` is an **unreliable** remote, so events can be missed; the helper also waits for the remote to appear and reconnects if it changes. The weapon's server handler is missing, so the source and meaning of every such effect, server acceptance, cooldowns, and whether each secret slash requires a fresh basic swing are unverified. The helper neither creates the effect nor proves that its requests reproduce the secret move. This has not been tested in-game. **Cuckoo Charge** is a separate technique in the references.

## Aimed skill request (experimental)

In Combat, choose **Aimed Skill Slot** to match an existing slot shown by the game's skill UI, then press **Use Aimed Skill on Nearest Mob**. This sends one `SkillKey` request with the selected slot and the position of the nearest live, non-friendly tagged mob within 150 studs. It has a half-second local request cooldown, excludes players, and refuses to send while bow charging. It does not automatically cast, equip or grant anything. The reference shows this request pattern in the game's skill prompt, but the server's slot mapping, ownership checks, cooldowns and effects are not available in the export. A different or unsuitable equipped skill may activate; choose the slot carefully. Some skills do not aim at an enemy, and line of sight is not checked. A sent request is not confirmation of a cast or damage; this has not been tested in-game.

See [the remote and skill audit](docs/remote-audit.md) for all 80 snapshot remote names, examples of observed calls, the 20 skill entries, and the limits of that evidence.

## Fall collision experiment

**Enable Fall Collision Experiment** is off by default. While it is enabled, jump or fall above a hostile tagged mob and press **Fall Collision Burst** once. The button requires a living character in the Freefall state and a live, non-friendly tagged mob whose primary part is 3–30 studs below and within four horizontal studs of your root. It sets your root's vertical assembly velocity to -175 studs/second once, keeps the current horizontal velocity, and applies a five-second local cooldown. It does not steer, teleport, continuously apply force, send a damage remote, or modify the enemy. Turning the toggle off prevents new bursts but cannot undo momentum already applied.

This is a physics experiment, **not a confirmed damage method**. The target check uses centre positions rather than actual collision geometry and does not check for walls. The enemy may not collide or move, and the server may reject or fail to see the movement. Only some mobs use the enemy fall-damage logic in the supplied reference; that logic checks the enemy's own vertical speed, not the player's. The burst can cause your character to take fall damage, die, get flung, or be corrected by the server. Test somewhere safe. No live-game damage has been verified.

## Roll loop (God Mode)

The God Mode controls cycle the selected **Roll Variants** using a single worker: `Normal` calls the Roll remote without arguments, while `Dive` calls it with `{Dive = true}`. These payloads appear in the supplied StarterPlayer ControlScript; the normal client uses the dive payload for an airborne dive. They are requests, not proof that the server grants invincibility, and sending them does not reproduce the client's roll or dive movement. The Dive variant may be rejected or have other in-game effects depending on the server and character state. Select only `Normal` if you do not want Dive requests. Selecting nothing pauses the loop.

The delay input accepts 0.05–5 seconds. The legacy Kiramisu+Dancer preset uses 0.32 seconds and takes precedence if both toggles are enabled; it does not check for equipment. Turning off one toggle leaves the loop running if the other is on. The storm-boot and Morline actions require contextual movement or hit data and are not included. Server validation, cooldowns, latency and attacks that bypass dodge can still cause damage; continuous invincibility is not guaranteed.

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
