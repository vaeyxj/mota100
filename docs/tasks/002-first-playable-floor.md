# Task 002 - First playable floor prototype

## Goal
Deliver the first runnable vertical slice of the Mota100 remake with a complete micro-loop of exploration and tower interactions.

## Scope
- build a single-floor grid prototype
- add keyboard movement with arrow keys and WASD
- support walls, potion pickup, key pickup, locked door consumption, enemy combat, and stairs victory
- add a simple HUD panel for stats and instructions
- add a lightweight headless verification script for gameplay rules

## Implemented files
- `scripts/game/game_constants.gd`
- `scripts/game/level_data.gd`
- `scripts/game/game_state.gd`
- `scripts/ui/board_view.gd`
- `scripts/main.gd`
- `scripts/tests/test_game_state.gd`
- `scenes/Main.tscn`

## Verification
- [x] headless rule verification passed
- [x] headless project launch passed
- [x] player can collect potion and key
- [x] door consumes a key
- [x] combat reduces HP and clears enemy tile
- [x] stairs complete the floor

## Notes
- visuals are placeholder modern blocks and labels rather than final art
- combat is deterministic stat comparison for now
- this slice is intended as the systems baseline for later content expansion
