class_name LevelState
extends Resource


const INT64_MAX = (1 << 63) - 1

enum Flag { BUTTON_ONE_CLICKED, BUTTON_TWO_CLICKED };

@export var flags: int


func _init():
	flags = 0


func has_flag(flag: int) -> bool:
	return flag <= 63 and (flags & 1 << flag) != 0

func set_flag(flag: int, active: bool) -> void:
	if flag > 63: return
	if active:
		flags |= 2 ** flag
	else:
		flags = flags & (2 ** flag ^ INT64_MAX);
