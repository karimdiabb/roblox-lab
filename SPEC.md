# Roblox Lab

## Goal

One Roblox world to try things out in and learn how making Roblox games works. Each test gets its own spot ("station") in the same world, so you can walk from one to the next and keep adding new ones.

Learning is the point, not the finished world. At the end you should understand how a Roblox game is designed, built, stored, secured, published and earned from, well enough to plan the first real game yourself.

The world does not have to be good enough for the public, but friends can join to try it.

## How you learn

The assistant does most of the building. You learn by seeing why, looking inside, and changing things yourself. You can switch at any time to writing small parts of each station yourself and having them reviewed; feature 10 is a good moment to decide. Every feature follows the same steps:

1. **Before:** a short explanation of the idea, why games use it, and which choices there are. You make the choices that matter.
2. **Build:** the feature is built and tested for you.
3. **Tour:** you open it in Studio and are shown where each part lives and what it does. Then the code: why it is built this way, what the common quick version looks like, and where that one goes wrong.
4. **Your turn:** you change one or two things yourself, with guidance, and see what happens. Breaking it is fine.
5. **Check:** you explain in your own words how it works, and ask whatever is still unclear.
6. **Lesson note:** a one-page summary is saved in `docs/lessons/`, so you can look it up later.

Rules for the explanations:
- Written for a software engineer who is new to Roblox. General programming is assumed; engine and Luau specifics, trade-offs and failure cases are explained, with comparisons to known ideas where they help.
- New Roblox words are explained once and added to `docs/glossary.md`.
- One new idea at a time, with the real code or object next to it.
- A feature is ticked off only when it works **and** you say you understand it.

### What you learn, and where

| Topic | Features |
|---|---|
| How Roblox works: Studio, objects, server and player | 1, 2, 3 |
| Building: parts, materials, terrain, light, scale | 5, 12 |
| Programming: Luau, events, modules, finding bugs | 3, 6, 7, 13 |
| Code design: structure, patterns, types, tests, reviews | 3, 4, 10, then every feature |
| Game design: goals, rewards, pace, balance | 5, 9 |
| Menu design: layout, readability, feedback, phone screens | 8 |
| Look and feel: effects, sound, animation | 11, 13 |
| Security: why the server decides and how cheating works | 7, 8, 15 |
| Storage: what to save, when, and what can go wrong | 14 |
| Earning: passes, products, fair prices, Roblox's share | 15 |
| Performance: why games lag and how to measure it | 16 |
| Publishing: access, store page, icon, player numbers | 17 |
| Working with files, Git and reviews | 2, then every feature |

### Code design, at a professional level

The code is written the way an experienced team would, and the focus is on how these ideas work out in Roblox:

- **Clear jobs:** each module does one thing, and you can tell from its name what that is.
- **Clear boundaries:** server, client and shared code only talk through a few defined, typed messages.
- **Settings apart from logic:** prices and rewards can change without touching the code that uses them.
- **Patterns with a reason:** a pattern is used when it solves a real problem here, and you learn which problem. You also learn when not to use one.
- **Planning for failure:** saving, purchases and messages can fail or arrive twice, and the code handles that.
- **Cleaning up:** what a station starts, it also stops, so the game does not slow down over time.
- **Testable logic:** rules such as "can this player afford it?" are kept apart from Roblox itself, so they can be tested in seconds.
- **Reviewing:** you read each pull request with a short checklist, so you learn to spot weak code yourself.

## Stack

| Part | Choice | Why |
|---|---|---|
| Game engine | Roblox Studio on Windows | The only way to build Roblox games |
| Language | Luau, strict mode | Roblox's own language; strict mode catches mistakes early |
| Code in files | Rojo 7.8.1, installed with Rokit | Keeps code in normal files, so Git works |
| Live connection | Studio's built-in MCP server | Build, playtest and take screenshots in Studio |
| Code checks | StyLua, selene, luau-lsp and Lune, from feature 4 | Formatting, common mistakes, types and tests |
| Coding guidance | EL4CTEO/roblox-skills | Keeps code in line with the current Roblox API |
| Look references | isaiahagi/roblox-ai | Examples from real games when choosing a look; for inspiration, not for copying |

Added only when a station needs them: Wally for libraries, and the SyphoDev skills for maps, models, effects and sound.

**Studio connection:** Studio runs on Windows and the code is written in a Linux sandbox. Docker's MCP gateway connects the two; this was tested on 2027-01-01. If it stops working, this project can move to working directly on Windows with Roblox's official plugin.

**Code sync:** Rojo is a second, separate connection. It needs the Rojo plugin in Studio and one port opened from the sandbox to Windows.

**Access:** the connection can change any Roblox place the signed-in account can open. This project only touches the Roblox Lab place.

## What only you can do

| When | What |
|---|---|
| Before feature 1 | Install Studio, sign in, create the private Roblox Lab game, switch on the Studio connection |
| Before feature 2 | Install the Rojo plugin in Studio, open the port on Windows |
| During setup | Create the empty GitHub repository |
| Every feature | Review and merge the pull request |
| Feature 14 | Switch on Studio's access to saved data |
| Feature 15 | Create the test product on your Roblox account |
| Feature 17 | Do Roblox's age check (face scan or ID) and answer its content question. The account must be at least 2 days old. Without the age check, two players can still be simulated in Studio |

## Architecture

- **One world:** a central plaza with the stations around it, each with a sign that says what it shows.
- **One module per station:** server code, client code and settings live in separate folders under the same station name. Server code stays hidden from players, which is the normal safe setup in Roblox.
- **Station loader:** finds, starts and stops every station by itself. Adding a test means adding its files, without changing the others. If one station breaks, the loader reports it and the rest keep working.
- **Map and code are separate:** the map is built in Studio and saved to Roblox, which keeps its version history. The code lives in this folder and in Git.

```
src/
  server/Stations/   what the server decides (scores, purchases, saving)
  client/Stations/   what the player sees (menus, effects)
  shared/Stations/   settings and rules both sides use
tests/               tests for the rules, run without Studio
docs/
  lessons/           one page per feature
  glossary.md        Roblox words in plain language
```

## Features

### Foundation
- [x] **1. Studio connection.** Done when a part is placed in the open world from the sandbox and a screenshot of it comes back.
- [ ] **2. Code sync.** Done when changing a file in this folder changes the script in Studio.
- [ ] **3. World and station loader.** First you pick the look of the world and its menus from two or three different directions, so everything after this is built in that look. Done when the look is chosen, a playtest starts on the plaza, a sample station loads by itself, a station can be switched off and on again, and a deliberately broken station does not stop the others.
- [ ] **4. Automatic checks.** Done when a pull request with a formatting mistake, a wrong type or a failing test is flagged on GitHub before you merge it.

### Stations
One at a time. The order can change, and new ideas can be added at any point.

- [ ] **5. Building and light.** The same small scene, built once plainly and once with good scale, materials, terrain and light. Done when both stand side by side and you have changed the mood of one yourself.
- [ ] **6. Movement.** Launch pad, moving platform and speed boost. Done when a player can use all three in a playtest.
- [ ] **7. Coins and score.** Done when picking up a coin raises the score on the leaderboard, and a faked score from the player's side is refused.
- [ ] **8. Menu and shop.** Done when coins buy an item, buying without enough coins is refused, and the menu is readable on a phone-sized screen.
- [ ] **9. Game loop.** Coins and shop become a loop: collect, upgrade, collect faster. Done when you have changed the prices and rewards and can tell what that does to the pace.
- [ ] **10. Clean up the code.** Review movement, coins and shop together, compare them with a well-known open-source Roblox codebase, and improve the structure without changing what players see. Done when a new shop item needs only one new entry in the settings and all tests still pass.
- [ ] **11. Effects and sound.** Done when a button plays an explosion with particles, sound and camera shake.
- [ ] **12. Generated 3D models.** Done when a model made from a text prompt stands in the world.
- [ ] **13. Characters.** Done when a computer-controlled, animated character follows the player around obstacles.
- [ ] **14. Saving.** Done when coins are still there after leaving and rejoining, and a failed save is handled without losing progress. Needs the game published (private is fine) and Studio's access to saved data switched on.
- [ ] **15. Robux test purchase.** Done when a test purchase in Studio gives the item exactly once, without spending real Robux. Purchases are only simulated inside Studio, so this station stays switched off in the version friends can join.
- [ ] **16. Performance.** A station that adds more and more objects. Done when you can see the slowdown in Studio's own tools, and an improved version runs better with the same number of objects.
- [ ] **17. Friends and publishing.** Done when a friend can join, both players see each other's actions, you have set the access, icon and description yourself, and you have found the player numbers in the Creator Dashboard. Access is set to friends only, and Studio's access to saved data is switched off first, so a test cannot damage friends' progress.

### Wrap-up
- [ ] **18. Plan a real game.** Done when you have written a one-page plan for a first real game, using the lesson notes.

## Out of scope

- A finished game for the public
- Market research, ads and real earnings; how earning works is covered, but doing it belongs to the first real game
- Models or animations made by hand in Blender
- Support for every device; testing happens on PC, plus a phone-sized check for menus
