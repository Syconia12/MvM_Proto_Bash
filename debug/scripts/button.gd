extends Button

var is_injured = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed() -> void:
	if !is_injured:
		text = "Injured"
		is_injured = true
	else:
		text = "Not Injured"
		is_injured = false
