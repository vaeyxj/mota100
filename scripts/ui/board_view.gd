class_name BoardView
extends Control

const GameConstantsRef = preload("res://scripts/game/game_constants.gd")
const TILE_SIZE := 72
const TILE_GAP := 8
const BOARD_PADDING := 16

var game_state = null

var tile_colors := {
	GameConstantsRef.TILE_WALL: Color("#243042"),
	GameConstantsRef.TILE_FLOOR: Color("#141b2d"),
	GameConstantsRef.TILE_PLAYER: Color("#4d8cff"),
	GameConstantsRef.TILE_KEY: Color("#f3c94b"),
	GameConstantsRef.TILE_DOOR: Color("#b97844"),
	GameConstantsRef.TILE_ENEMY: Color("#d65757"),
	GameConstantsRef.TILE_POTION: Color("#3fbf92"),
	GameConstantsRef.TILE_STAIRS: Color("#8d72ff"),
}

var tile_glyphs := {
	GameConstantsRef.TILE_WALL: "",
	GameConstantsRef.TILE_FLOOR: "",
	GameConstantsRef.TILE_PLAYER: "YOU",
	GameConstantsRef.TILE_KEY: "KEY",
	GameConstantsRef.TILE_DOOR: "DOOR",
	GameConstantsRef.TILE_ENEMY: "FOE",
	GameConstantsRef.TILE_POTION: "+HP",
	GameConstantsRef.TILE_STAIRS: "GO",
}

func _ready() -> void:
	custom_minimum_size = Vector2(720, 620)

func set_game_state(value) -> void:
	game_state = value
	queue_redraw()

func _draw() -> void:
	if game_state == null:
		return

	var board_width: float = game_state.width * TILE_SIZE + (game_state.width - 1) * TILE_GAP + BOARD_PADDING * 2
	var board_height: float = game_state.height * TILE_SIZE + (game_state.height - 1) * TILE_GAP + BOARD_PADDING * 2
	var board_rect := Rect2(Vector2.ZERO, Vector2(board_width, board_height))
	draw_rect(board_rect, Color("#0b1020"), true)

	var font := ThemeDB.fallback_font
	var font_size := 16

	for y in range(game_state.height):
		for x in range(game_state.width):
			var tile: String = game_state.tile_at_display(Vector2i(x, y))
			var color: Color = tile_colors.get(tile, Color.WHITE)
			var position := Vector2(
				BOARD_PADDING + x * (TILE_SIZE + TILE_GAP),
				BOARD_PADDING + y * (TILE_SIZE + TILE_GAP)
			)
			var tile_rect := Rect2(position, Vector2(TILE_SIZE, TILE_SIZE))
			draw_rect(tile_rect, color, true)
			draw_rect(tile_rect, Color("#25304a"), false, 2.0)

			var glyph := String(tile_glyphs.get(tile, ""))
			if glyph.is_empty():
				continue

			var glyph_size := font.get_string_size(glyph, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
			var glyph_position := position + Vector2(
				(TILE_SIZE - glyph_size.x) * 0.5,
				(TILE_SIZE + glyph_size.y) * 0.5 - 8.0
			)
			draw_string(font, glyph_position, glyph, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color("#f8fafc"))
