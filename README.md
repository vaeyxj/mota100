# Mota100 Remake

Modern remake of 魔塔100 built with Godot, focused on delivering the classic core loop first and iterating on modern UI/interaction polish afterward.

## Current status

The repository now includes a runnable first playable prototype.

Included in the current build:
- a Godot 4 project scaffold
- a first-floor micro demo with movement and interactions
- a simple modern placeholder HUD and board presentation
- headless gameplay verification for the core rule loop

## Current gameplay slice

The current prototype supports:
- grid movement with arrow keys or WASD
- wall blocking
- HP potion pickup
- yellow key pickup
- yellow door unlock and key consumption
- deterministic combat against a sample enemy
- stairs victory condition

## Planned gameplay direction

- preserve classic 魔塔 structure: grid movement, keys/doors, combat numbers, item pickups, floor progression
- redesign presentation with modern UI and cleaner interaction feedback
- prioritize systems correctness and playability before visual polish

## Development workflow

Subtasks are documented under `docs/tasks/`.
A rolling summary is kept in `docs/development-log.md`.

## Environment

- Engine: Godot 4
- Target: macOS development first, iOS export support next

## Run locally

Graphical run:
1. Open the project in Godot
2. Run `scenes/Main.tscn`
3. Use arrow keys or WASD to clear the sample floor

Headless verification:
```bash
"/Applications/Godot.app/Contents/MacOS/Godot" --headless --path "/Users/yuxijian/claudeProjects/mota100" --script res://scripts/tests/test_game_state.gd
```

## Next milestone

1. replace placeholder rendering with reusable tile/UI components
2. separate level content from game rules more cleanly
3. expand stats, enemy variety, items, and floor progression
