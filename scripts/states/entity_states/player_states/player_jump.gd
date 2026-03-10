extends EntityState
class_name PlayerJump

#TODO: Elevate this var and make const when finalised
#Experiment: Moved to ConstantStats
#@export var JUMP_FORCE : float = 300.0
#@export var MAX_SPEED : float = 200.0

#Moved to falling
#var double_jump : bool = true

func enter() -> void:
	#Moved to falling
	#double_jump = true
	parent_entity.velocity.y -= parent_entity.constant_stats.JUMP_FORCE
	$"../../AnimatedSprite2D".animation = "Jump"

func exit() -> void:
	pass

func on_physics_process(delta : float) -> void:
	if !parent_entity.is_on_floor():
		parent_entity.velocity += parent_entity.get_gravity() * delta
		
	# Assuming we want air movement; don't want to switch to move state
	# 	as we might want different movement controls
	var direction : float = Input.get_axis("move_left", "move_right")
	if direction:
		parent_entity.velocity.x = direction * parent_entity.constant_stats.MAX_SPEED
	else:
		parent_entity.velocity.x = move_toward(parent_entity.velocity.x, 0, 
		parent_entity.constant_stats.MAX_SPEED)
	
	#Moved to falling
	#if Input.is_action_just_pressed("jump") and double_jump:
		#parent_entity.velocity.y -= JUMP_FORCE
		#double_jump = false
		
	if parent_entity.velocity.y > -10:
		transitioned.emit(self, "player_falling")
	
	if Input.is_action_just_pressed("dash"):
		parent_entity.velocity.y = 0
		transitioned.emit(self, "player_dash")
		
	
	
