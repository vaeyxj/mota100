class_name GameConstants
extends RefCounted

const TILE_WALL := "#"
const TILE_FLOOR := "."
const TILE_PLAYER := "P"
const TILE_KEY := "k"
const TILE_DOOR := "D"
const TILE_ENEMY := "E"
const TILE_POTION := "H"
const TILE_STAIRS := "S"

const INITIAL_HP := 180
const INITIAL_ATTACK := 32
const INITIAL_DEFENSE := 10
const POTION_HP := 50

const TILE_LABELS := {
	TILE_WALL: "Wall",
	TILE_FLOOR: "Floor",
	TILE_KEY: "Key",
	TILE_DOOR: "Door",
	TILE_ENEMY: "Enemy",
	TILE_POTION: "Potion",
	TILE_STAIRS: "Stairs",
}

const ENEMY_SLIME := {
	"name": "Green Slime",
	"hp": 50,
	"attack": 24,
	"defense": 8,
}
