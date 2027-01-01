# Roblox Lab

One Roblox world to try things out in and learn how making Roblox games works. Every test has its own station in the same world.

The plan and progress are in [SPEC.md](SPEC.md).

## Install

1. Install [Roblox Studio](https://create.roblox.com/docs/studio/setup) and [Rokit](https://github.com/rojo-rbx/rokit).
2. Run `rokit install` in this folder. This installs the right version of Rojo.
3. Run `rojo plugin install` on the computer with Studio, then restart Studio.

## Run

1. Run `rojo serve` in this folder.
2. Open the Roblox Lab place in Studio.
3. In the **Plugins** tab, open **Rojo** and click **Connect**.

Changes in `src/` now appear in Studio. Press **Play** to try the world.

The map is not in this repository. It is saved in the Roblox Lab place on Roblox. Rojo only syncs to that place; to use another one, change `servePlaceIds` in `default.project.json`.

## Test

Run `rojo build -o roblox-lab.rbxlx` to check that the project builds. Automatic tests follow in feature 4 of the spec.
