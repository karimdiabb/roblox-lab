# 1. Studio connection and the three DataModels

## The idea

A Roblox place is one tree of objects, the **DataModel**. Explorer shows that tree, and Properties shows the fields of the selected object. It is close to a DOM: you build the world by adding nodes and setting properties.

Pressing Play does not run the tree you were editing. Studio copies it and starts a server and a client from that copy, so there are three separate trees:

| DataModel | What it is | After you stop |
|---|---|---|
| Edit | The place itself, the one you save | Stays |
| Server | The simulated game server | Thrown away |
| Client | One player's replica of the server's tree | Thrown away |

That is why a block returns to its old place after a playtest. Nothing was reverted: the original never changed.

## What we measured

One block, changed during a playtest:

| Step | Edit | Server | Client |
|---|---|---|---|
| Start | green, y = 3 | green, y = 3 | green, y = 3 |
| Server makes it blue and moves it to y = 30 | green, y = 3 | blue, y = 30 | blue, y = 30 |
| Client makes it red | green, y = 3 | **blue** | red |

- **Changes replicate from server to client, not back.** A cheater who edits their own copy only fools their own screen.
- **The client sees `ServerScriptService` as empty.** Server code is never sent to players.

There is one important exception. The server hands the physics of some unanchored parts, including the player's own character, to a nearby client. This is called **network ownership**, and it means that positions can be faked. Feature 6 comes back to this.

## Anchored

`Anchored = true` takes a part out of the physics simulation. Gravity and collisions no longer move it, but code still can. Static scenery should always be anchored: it is cheaper, and it does not fall over.

The default gravity is 196.2 studs/s². A stud is 0.28 m, so that is about 55 m/s², or 5.6 times Earth's gravity. It keeps jumps short and snappy, and it is a setting you can change: `Workspace.Gravity`.

## Where to look

- The world: `Workspace` in Explorer
- Switching between server and client view: the button in the top bar during a playtest
