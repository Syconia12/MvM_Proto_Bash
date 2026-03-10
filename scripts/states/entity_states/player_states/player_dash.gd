extends EntityState

#TODO: Elevate this var and make const when finalised
#Experiment: Moved to ConstantStats
#@export var DASH_SPEED : float = 500.0
#@export var DASH_DECAY : float = 0.05
#@export var MAX_SPEED : float = 200.0

func enter() -> void:
	$"../../AnimatedSprite2D".animation = "Dash"
	if parent_entity.is_right:
		parent_entity.velocity.x = parent_entity.constant_stats.DASH_SPEED
	else:
		parent_entity.velocity.x = -parent_entity.constant_stats.DASH_SPEED
		
func exit() -> void:
	pass
	
func on_physics_process(delta : float) -> void:
	# Implement easing
	if !parent_entity.is_on_floor():
		parent_entity.velocity += parent_entity.get_gravity() * delta
		
	parent_entity.velocity.x = move_toward(parent_entity.velocity.x, 0,
	parent_entity.constant_stats.DASH_SPEED*parent_entity.constant_stats.DASH_DECAY)
	
	if (Input.is_action_just_pressed("jump") and parent_entity.is_on_floor()
	and !(abs(parent_entity.velocity.x) > 0)):
		transitioned.emit(self, "player_jump")
	
	if !parent_entity.is_on_floor() and !(abs(parent_entity.velocity.x) > 0):
		#print(parent_entity.is_on_floor())
		#print(abs(parent_entity.velocity.x))
		transitioned.emit(self, "player_falling")
	
	if ((Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"))
	and !(abs(parent_entity.velocity.x) > 0)):
		transitioned.emit(self, "player_move")
	
	if parent_entity.velocity.x == 0:
		transitioned.emit(self, "player_idle")
