extends Node

signal on_level_selected(level: int)
signal on_game_exit_pressed()

func emit_on_level_selected(level: int) -> void:
	on_level_selected.emit(level)
	
func emit_on_game_exit_pressed() -> void:
	on_game_exit_pressed.emit()
