# 2. Code sync and shared modules

## The idea

Studio keeps scripts inside the place file, which Git cannot compare or merge. Rojo turns that around: the files in `src/` are the source of truth, and a plugin in Studio keeps the DataModel equal to them.

`default.project.json` is the mapping between the two:

| Folder | Place in the DataModel | Who can see it |
|---|---|---|
| `src/server` | `ServerScriptService.Server` | Server only |
| `src/client` | `StarterPlayer.StarterPlayerScripts.Client` | Copied to every player |
| `src/shared` | `ReplicatedStorage.Shared` | Both |

The file name decides the kind of script:

| File | Becomes |
|---|---|
| `Name.server.luau` | Script, runs on the server |
| `Name.client.luau` | LocalScript, runs on the client |
| `Name.luau` | ModuleScript, runs only when something requires it |
| `init.*.luau` | The folder itself becomes the script |

Only code is mapped. The map stays in Studio, because Rojo removes what it does not know inside the folders it manages.

## Sync goes one way

What we measured:

| Change | Result |
|---|---|
| A file is changed, renamed or added | Studio follows by itself |
| A synced script is changed in Studio | The file stays the same, and the next change to that file overwrites the edit |

So code is edited in files, never in Studio. Switching Git branches also changes the files, and Studio follows that too.

## Shared code is not shared state

`src/shared/Greeting.luau` counts how often it is called. The server calls it twice and the client once:

```text
Hello from the server, greeting 1
Hello from the server, greeting 2
Hello from the client, greeting 1
```

The client starts at 1 again. A ModuleScript runs once **per side** and is then cached there, so the server and every client have their own copy of its variables. Within one side it does behave like a singleton.

This is a common source of bugs: a table with player data in a shared module looks like one table, but it is a different one on each side. State only crosses over through something that replicates, such as attributes or remote events.

What belongs in `shared`: types, settings, and pure functions. Not state, and not secrets, because players can read everything in it.

## The place lock

`servePlaceIds` lists the places Rojo may sync to. Studio once opened a local recovery copy, which has place ID 0, and Rojo refused it. Without the lock, the code would have gone into the wrong place.
