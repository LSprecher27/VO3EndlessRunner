# SaveManager.gd
# Handles persistent local JSON storage for high scores, gadgets, and settings.
extends Node

const SAVE_PATH := "user://afterburn_save.json"

var save_data := {
	"high_score": 0,
	"total_crystals": 0,
	"unlocked_gadgets": ["basic_thruster"],
	"equipped_gadget": "basic_thruster",
	"master_volume": 1.0
}

func _ready() -> void:
	load_game()

# Writes save_data dictionary to local disk as JSON
func save_game() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data, "\t"))

# Loads existing save file or creates a fresh one on first launch
func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		save_game()
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) == TYPE_DICTIONARY:
		save_data.merge(parsed, true)
