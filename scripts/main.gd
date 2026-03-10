extends Control

const GameStateScript = preload("res://scripts/game/game_state.gd")
const LevelDataScript = preload("res://scripts/game/level_data.gd")
const BoardViewScript = preload("res://scripts/ui/board_view.gd")

const MOVE_VECTORS := {
	KEY_UP: Vector2i.UP,
	KEY_W: Vector2i.UP,
	KEY_DOWN: Vector2i.DOWN,
	KEY_S: Vector2i.DOWN,
	KEY_LEFT: Vector2i.LEFT,
	KEY_A: Vector2i.LEFT,
	KEY_RIGHT: Vector2i.RIGHT,
	KEY_D: Vector2i.RIGHT,
}

var game_state = null
var board_view = null
var hp_value_label: Label
var attack_value_label: Label
var defense_value_label: Label
var keys_value_label: Label
var status_label: Label
var objective_label: Label

func _ready() -> void:
	game_state = GameStateScript.new().build_from_rows(LevelDataScript.first_floor_rows())
	_build_ui()
	_refresh_ui()
	print("Mota100 playable prototype ready.")

func _unhandled_key_input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return
	if not event.pressed or event.echo:
		return
	if not MOVE_VECTORS.has(event.keycode):
		return

	var moved: bool = game_state.attempt_move(MOVE_VECTORS[event.keycode])
	if moved:
		board_view.queue_redraw()
	_refresh_ui()

func _build_ui() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var root := HBoxContainer.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.offset_left = 24
	root.offset_top = 24
	root.offset_right = -24
	root.offset_bottom = -24
	root.add_theme_constant_override("separation", 24)
	add_child(root)

	board_view = BoardViewScript.new()
	board_view.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	board_view.size_flags_vertical = Control.SIZE_EXPAND_FILL
	board_view.set_game_state(game_state)
	root.add_child(board_view)

	var side_panel := PanelContainer.new()
	side_panel.custom_minimum_size = Vector2(320, 0)
	side_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(side_panel)

	var panel_margin := MarginContainer.new()
	panel_margin.add_theme_constant_override("margin_left", 20)
	panel_margin.add_theme_constant_override("margin_top", 20)
	panel_margin.add_theme_constant_override("margin_right", 20)
	panel_margin.add_theme_constant_override("margin_bottom", 20)
	side_panel.add_child(panel_margin)

	var panel_content := VBoxContainer.new()
	panel_content.add_theme_constant_override("separation", 16)
	panel_margin.add_child(panel_content)

	var title := Label.new()
	title.text = "Mota100 Prototype"
	title.add_theme_font_size_override("font_size", 28)
	panel_content.add_child(title)

	objective_label = Label.new()
	objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective_label.text = "Collect the key, open the door, defeat the slime, and reach the stairs."
	panel_content.add_child(objective_label)

	hp_value_label = _add_stat_row(panel_content, "HP")
	attack_value_label = _add_stat_row(panel_content, "ATK")
	defense_value_label = _add_stat_row(panel_content, "DEF")
	keys_value_label = _add_stat_row(panel_content, "Keys")

	var controls_title := Label.new()
	controls_title.text = "Controls"
	controls_title.add_theme_font_size_override("font_size", 20)
	panel_content.add_child(controls_title)

	var controls_body := Label.new()
	controls_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	controls_body.text = "Move with arrow keys or WASD. Every move is a single tower step."
	panel_content.add_child(controls_body)

	var status_title := Label.new()
	status_title.text = "Status"
	status_title.add_theme_font_size_override("font_size", 20)
	panel_content.add_child(status_title)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.custom_minimum_size = Vector2(0, 140)
	panel_content.add_child(status_label)

	var legend_title := Label.new()
	legend_title.text = "Legend"
	legend_title.add_theme_font_size_override("font_size", 20)
	panel_content.add_child(legend_title)

	var legend := Label.new()
	legend.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	legend.text = "YOU = hero\nKEY = yellow key\nDOOR = locked door\nFOE = enemy\n+HP = potion\nGO = stairs"
	panel_content.add_child(legend)

func _add_stat_row(parent: VBoxContainer, label_text: String) -> Label:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	parent.add_child(row)

	var name_label := Label.new()
	name_label.text = label_text
	name_label.custom_minimum_size = Vector2(72, 0)
	row.add_child(name_label)

	var value_label := Label.new()
	value_label.add_theme_font_size_override("font_size", 22)
	row.add_child(value_label)
	return value_label

func _refresh_ui() -> void:
	hp_value_label.text = str(game_state.hp)
	attack_value_label.text = str(game_state.attack)
	defense_value_label.text = str(game_state.defense)
	keys_value_label.text = str(game_state.yellow_keys)
	status_label.text = game_state.last_message
	if game_state.has_won:
		objective_label.text = "Victory. This first floor slice is complete."
