extends Resource

class_name LevelsDataResource


@export var levels: Array[LevelSettignResource]


func get_level_count() -> void:
	return levels.size()

func get_level_data(level: int) -> LevelSettignResource:
	for ld in levels:
		if ld.get_level_number() == level:
			return ld
	return null
