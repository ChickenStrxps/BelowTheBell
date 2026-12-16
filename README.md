# Below the Bell

**Your sonar is also a dinner bell.** An original Roblox multiplayer prototype.

## Play locally

Install [Rojo 7.6.1](https://github.com/rojo-rbx/rojo/releases/tag/v7.6.1) and [Lune 0.10.5](https://github.com/lune-org/lune/releases/tag/v0.10.5) on PATH. From the repository root run

```sh
lune run tests/run.luau
rojo build default.project.json -o game.rbxlx
```

Open game.rbxlx in Roblox Studio and press Play. Use the built-in movement and proximity controls. Swim beneath the brass platform. Ring the buoy to light up pearls for everyone. Gather three and return to the buoy to bank them. Watch the red hunter and surface for air. A death costs unbanked pearls.

## Current scope

One handcrafted test space built at server startup. Progress lasts one server session. The hunter follows the latest ping and falls back to a patrol. It has no navigation mesh. No live place is connected.

[World design](DESIGN.md) · [Continuous development brief](CLIMB.md) · [Playtest and release](PLAYTEST.md)

For contributions, include the test output, the gameplay consequence and a before/after clip for visible changes. Use original or licensed assets and document their source.
