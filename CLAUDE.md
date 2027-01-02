# Roblox Lab

Plan, learning steps, architecture and progress: `SPEC.md`.

## Stack
Luau in strict mode, Roblox Studio on Windows, Rojo 7.8.1 through Rokit, and Studio's MCP server through the sandbox's MCP gateway.

## Commands
- `rojo build -o roblox-lab.rbxlx` checks that the project builds. Git ignores the result.
- `rojo serve --address 0.0.0.0` in the sandbox. The address is needed because Studio connects from Windows through a published port. Rojo has no password, so publish that port on 127.0.0.1 only.
- Rokit cannot download tools inside the sandbox. Download the official release with `curl`, check its SHA-256 and put it in `~/.rokit/tool-storage/<owner>/<repo>/<version>/`.

## Working in Studio
- Call `list_roblox_studios` first and only touch the place **Roblox Lab** (placeId 108008728010270). Stop if another place is open instead.
- Before writing Roblox code, check `get_best_practices` and the skills in Studio. They are newer than `.claude/skills`, so they win when the two disagree.
- Code is edited in `src/`, never in Studio, because sync goes one way and Rojo overwrites it. Switching branches while Rojo runs also changes the code in Studio. The map is edited in Studio, never in Rojo.
- After a change, playtest it and read the console before saying that it works. Save the place when a map change is finished.

## Conventions
- Every file starts with `--!strict`.
- The server decides. Never trust a value that the player's side sends.
- Station files share one name in `src/server/Stations`, `src/client/Stations` and `src/shared/Stations`.

## Teaching
- Follow the six steps under "How you learn" in `SPEC.md` for every feature. Teach at the level of a software engineer who is new to Roblox: skip general programming, go into engine specifics, trade-offs and failure cases.
- Only tick off a feature when it works and the user says that they understand it.
