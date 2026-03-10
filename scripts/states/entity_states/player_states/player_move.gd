extends EntityState
class_name PlayerMove

#TODO: Elevate this var
#Experiment: Moved to ConstantStats
#@export var MAX_SPEED : float = 200.0

func enter() -> void:
	$"../../AnimatedSprite2D".animation = "Run"
	
func exit() -> void:
	pass

func on_physics_process(delta : float) -> void:
	var direction : float = Input.get_axis("move_left", "move_right")
	if direction:
		parent_entity.velocity.x = direction * parent_entity.constant_stats.MAX_SPEED
	else:
		parent_entity.velocity.x = move_toward(parent_entity.velocity.x, 0, 
		parent_entity.constant_stats.MAX_SPEED)
	
	if Input.is_action_just_pressed("jump") and parent_entity.is_on_floor():
		transitioned.emit(self, "player_jump")
	
	if Input.is_action_just_pressed("dash"):
		transitioned.emit(self, "player_dash")
	
	if !parent_entity.is_on_floor():
		transitioned.emit(self, "player_falling")
	
	if parent_entity.velocity.x == 0:
		transitioned.emit(self, "player_idle")
	
