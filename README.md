# Kimpilgrammed-

A standalone Pilgrammed Luau utility with a read-only reference catalogue. `Kimpilgrammed.lua` contains the original UI and an embedded snapshot so it does not need local module loading at runtime. The script loads Rayfield from an external URL; running it executes code fetched from that URL.

## Reference data

The **Reference** tab searches names and Roblox classes from the two supplied binary model snapshots. Despite their `.txt` extensions, the source attachments are Roblox binary models. The catalogue records direct children of:

- `ReplicatedStorage`: Arrows, Accessories, Armors, Helmets, Materials, Tools, Techniques, Skills and Remotes.
- `Workspace`: NPCs and Map.

`data/reference.json` is the editable source of the embedded catalogue; it includes the source filenames and SHA-256 hashes. Repeated names are grouped by class with counts. The snapshots do not establish which entries are new or still available in a live server. They do not provide verified item stats, remote arguments or asset IDs here, so those are not inferred. Workspace names are the entries present in that particular capture, not an exhaustive map of the game.

The catalogue is informational. Gameplay controls use live objects instead of snapshot entries: arrows can be reloaded with **Refresh Arrows**, NPC dialog uses live `Workspace.NPCs` prompts and can be rescanned, and Bank/Roll/Block are resolved from live `ReplicatedStorage.Remotes` with their recorded classes checked. Missing folders or remotes do not block startup; looping controls wait for missing remotes to appear. The executor-specific features and external Rayfield dependency still need a compatible Roblox environment.

## Auto Parry timing

Auto Parry repeatedly sends block and release commands; it does not detect an incoming attack. **Parry Hold** controls the time between press and release (0.01–1 second), and **Parry Gap** controls the delay before the next press (0.03–1 second). The original defaults are 0.01 and 0.05 seconds. Changes take effect on the next wait, and disabling the toggle sends a release. The latency label is an estimate from `Player:GetNetworkPing()` when available; it is informational and does not automatically correct timing.

Latency, server-side timing and non-parryable attacks mean this cannot guarantee a parry. Pulse timings should be tested and adjusted in game; reducing them does not necessarily improve results, and scheduler/frame timing limits their precision.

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
