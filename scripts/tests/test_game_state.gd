extends SceneTree

const GameConstantsRef = preload("res://scripts/game/game_constants.gd")
const GameStateScript = preload("res://scripts/game/game_state.gd")
const LevelDataScript = preload("res://scripts/game/level_data.gd")

var _failed := false

func _init() -> void:
	var state = GameStateScript.new().build_from_rows(LevelDataScript.first_floor_rows())
	_assert_equal(state.player_position, Vector2i(1, 1), "player starts at expected tile")
	_assert_equal(state.hp, GameConstantsRef.INITIAL_HP, "player starts with base hp")

	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can move onto floor")
	_assert_equal(state.player_position, Vector2i(2, 1), "player moved right once")
	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can move right again")
	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can reach potion")
	_assert_equal(state.hp, GameConstantsRef.INITIAL_HP + GameConstantsRef.POTION_HP, "potion increases hp")

	_assert_true(state.attempt_move(Vector2i.LEFT), "player can step back from potion")
	_assert_true(state.attempt_move(Vector2i.DOWN), "player can move into the corridor")
	_assert_true(state.attempt_move(Vector2i.DOWN), "player can reach the key row and collect the key")
	_assert_equal(state.yellow_keys, 1, "key pickup increments count")

	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can unlock door")
	_assert_equal(state.yellow_keys, 0, "unlocking door consumes key")
	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can step onto floor after door")
	_assert_true(state.attempt_move(Vector2i.RIGHT), "player can defeat the enemy")
	_assert_equal(state.player_position, Vector2i(6, 3), "player stands on enemy tile after combat")
	_assert_true(state.hp < GameConstantsRef.INITIAL_HP + GameConstantsRef.POTION_HP, "combat consumes hp")

	_assert_true(state.attempt_move(Vector2i.RIGHT), "player reaches stairs and wins")
	_assert_true(state.has_won, "stairs mark the floor as complete")

	if _failed:
		quit(1)
		return

	print("GameState verification passed.")
	quit(0)

func _assert_true(condition: bool, message: String) -> void:
	if condition:
		return
	_failed = true
	push_error("ASSERTION FAILED: %s" % message)

func _assert_equal(actual, expected, message: String) -> void:
	if actual == expected:
		return
	_failed = true
	push_error("ASSERTION FAILED: %s | expected=%s actual=%s" % [message, str(expected), str(actual)])
