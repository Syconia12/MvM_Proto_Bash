class_name Level
extends Node2D


@export var state: LevelState


func has_flag(flag: int) -> bool:
	return state.has_flag(flag)

func set_flag(flag: int, active: bool) -> void:
	state.set_flag(flag, active)
	ResourceSaver.save(state, state.resource_path)
