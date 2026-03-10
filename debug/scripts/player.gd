extends CharacterBody2D
#Debug visibility
@export var injured = false
@export var constant_stats : Node

var is_right = true
var inj_btn = null

func _ready() -> void:
	# debug inj button
	var inj_btn = $Button
	inj_btn.pressed.connect(_button_pressed)

# debug inj button
func _button_pressed():
	if !injured:
		injured = true
	else:
		injured = false

func _physics_process(delta: float) -> void:
	#temp
	var direction : float = Input.get_axis("move_left", "move_right")
	if direction > 0:
		is_right = true
		$AnimatedSprite2D.flip_h = false
	elif direction < 0:
		is_right = false
		$AnimatedSprite2D.flip_h = true
	move_and_slide()
	#print(velocity)
