extends Object

class_name LevelDataSelector

const LEVELS_DATA: LevelsDataResource = preload("res://Resources/levels_data.tres")

static func get_level_setting(level: int) -> LevelSettignResource:
	return LEVELS_DATA.get_level_data(level)
