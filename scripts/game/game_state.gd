class_name GameState
extends RefCounted

const GameConstantsRef = preload("res://scripts/game/game_constants.gd")

var width := 0
var height := 0
var tiles: Array = []
var player_position := Vector2i.ZERO
var hp := GameConstantsRef.INITIAL_HP
var attack := GameConstantsRef.INITIAL_ATTACK
var defense := GameConstantsRef.INITIAL_DEFENSE
var yellow_keys := 0
var last_message := "Explore the tower. Reach the stairs."
var has_won := false

func build_from_rows(rows: Array[String]):
	_load_rows(rows)
	return self

func _load_rows(rows: Array[String]) -> void:
	height = rows.size()
	width = rows[0].length()
	tiles.clear()

	for y in range(height):
		var row: Array[String] = []
		for x in range(width):
			var tile := rows[y].substr(x, 1)
			if tile == GameConstantsRef.TILE_PLAYER:
				player_position = Vector2i(x, y)
				row.append(GameConstantsRef.TILE_FLOOR)
			else:
				row.append(tile)
		tiles.append(row)

func attempt_move(direction: Vector2i) -> bool:
	if has_won:
		last_message = "You already cleared this floor."
		return false

	var target := player_position + direction
	if not is_in_bounds(target):
		last_message = "The tower wall blocks your path."
		return false

	var tile := get_tile(target)
	match tile:
		GameConstantsRef.TILE_WALL:
			last_message = "A wall blocks the way."
			return false
		GameConstantsRef.TILE_FLOOR:
			player_position = target
			last_message = "You move forward."
			return true
		GameConstantsRef.TILE_KEY:
			yellow_keys += 1
			set_tile(target, GameConstantsRef.TILE_FLOOR)
			player_position = target
			last_message = "You picked up a yellow key."
			return true
		GameConstantsRef.TILE_DOOR:
			if yellow_keys <= 0:
				last_message = "The yellow door is locked."
				return false
			yellow_keys -= 1
			set_tile(target, GameConstantsRef.TILE_FLOOR)
			player_position = target
			last_message = "You unlocked the yellow door."
			return true
		GameConstantsRef.TILE_POTION:
			hp += GameConstantsRef.POTION_HP
			set_tile(target, GameConstantsRef.TILE_FLOOR)
			player_position = target
			last_message = "+%d HP potion collected." % GameConstantsRef.POTION_HP
			return true
		GameConstantsRef.TILE_ENEMY:
			return _resolve_enemy(target)
		GameConstantsRef.TILE_STAIRS:
			player_position = target
			has_won = true
			last_message = "Floor clear. You reached the stairs."
			return true
		_:
			last_message = "Nothing happens."
			return false

func _resolve_enemy(target: Vector2i) -> bool:
	var enemy: Dictionary = GameConstantsRef.ENEMY_SLIME
	var enemy_defense := int(enemy["defense"])
	var player_damage: int = max(1, attack - enemy_defense)
	if attack <= enemy_defense:
		last_message = "%s is too tough right now." % String(enemy["name"])
		return false

	var enemy_hp := int(enemy["hp"])
	var enemy_attack := int(enemy["attack"])
	var turns_to_win := int(ceil(float(enemy_hp) / float(player_damage)))
	var enemy_damage: int = max(0, enemy_attack - defense)
	var total_damage: int = enemy_damage * max(0, turns_to_win - 1)
	if hp <= total_damage:
		last_message = "You need more HP before fighting %s." % String(enemy["name"])
		return false

	hp -= total_damage
	set_tile(target, GameConstantsRef.TILE_FLOOR)
	player_position = target
	last_message = "You defeated %s and lost %d HP." % [String(enemy["name"]), total_damage]
	return true

func is_in_bounds(position: Vector2i) -> bool:
	return position.x >= 0 and position.y >= 0 and position.x < width and position.y < height

func get_tile(position: Vector2i) -> String:
	return tiles[position.y][position.x]

func set_tile(position: Vector2i, value: String) -> void:
	tiles[position.y][position.x] = value

func tile_at_display(position: Vector2i) -> String:
	if position == player_position:
		return GameConstantsRef.TILE_PLAYER
	return get_tile(position)
