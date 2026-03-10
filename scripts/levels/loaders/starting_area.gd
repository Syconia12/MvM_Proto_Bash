extends Level

@onready var ButtonOne: Button = $ButtonOne

func _ready() -> void:
	ButtonOne.disabled = has_flag(LevelState.Flag.BUTTON_ONE_CLICKED)


func _on_button_one_pressed() -> void:
	ButtonOne.disabled = true
	set_flag(LevelState.Flag.BUTTON_ONE_CLICKED, true)
