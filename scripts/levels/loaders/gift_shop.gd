extends Level

@onready var ButtonTwo: Button = $ButtonTwo


func _ready() -> void:
	ButtonTwo.disabled = has_flag(LevelState.Flag.BUTTON_TWO_CLICKED)


func _on_button_two_pressed() -> void:
	ButtonTwo.disabled = true
	set_flag(LevelState.Flag.BUTTON_TWO_CLICKED, true)
