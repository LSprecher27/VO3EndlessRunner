
extends Node

enum GameState { MENU, PLAYING, PAUSED, GAME_OVER }
var current_state: GameState = GameState.MENU

signal state_changed(new_state: GameState)
signal stats_updated(score: int, distance: float, energy: float)

var score: int = 0
var distance: float = 0.0
var energy: float = 100.0


func change_state(new_state: GameState) -> void:
	current_state = new_state
	get_tree().paused = (new_state == GameState.PAUSED)
	state_changed.emit(new_state)


func start_new_run() -> void:
	score = 0
	distance = 0.0
	energy = 100.0
	stats_updated.emit(score, distance, energy)
	change_state(GameState.PLAYING)
	
func collect_crystal(value: int = 10, energy_gain: float = 15.0) -> void:
	score += value
	energy = clamp(energy + energy_gain, 0.0, 100.0)
	SaveManager.save_data["total_crystals"] += 1
	stats_updated.emit(score, distance, energy)


func trigger_game_over() -> void:
	if current_state == GameState.GAME_OVER:
		return
	if score > SaveManager.save_data["high_score"]:
		SaveManager.save_data["high_score"] = score
	SaveManager.save_game()
	change_state(GameState.GAME_OVER)
