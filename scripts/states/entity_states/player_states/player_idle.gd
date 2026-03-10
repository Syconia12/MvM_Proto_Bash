extends EntityState
class_name PlayerIdle

func enter() -> void:
	$"../../AnimatedSprite2D".animation = "Idle"
	
func exit() -> void:
	pass
	
func on_physics_process(delta : float) -> void:
	if (Input.is_action_just_pressed("move_left") or 
	Input.is_action_just_pressed("move_right")):
		transitioned.emit(self, "player_move")
		
	if Input.is_action_just_pressed("dash"):
		transitioned.emit(self, "player_dash")
	
	if Input.is_action_just_pressed("jump"):
		transitioned.emit(self, "player_jump")
