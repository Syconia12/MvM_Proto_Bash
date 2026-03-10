extends Node

@export var parent_entity : CharacterBody2D
@export var initial_state : State

var states : Dictionary = {}
var current_state : State
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if parent_entity:
		for state in get_children():
			if state is EntityState:
				states[state.name.to_lower()] = state
				state.parent_entity = parent_entity
				state.transitioned.connect(on_state_transition)
	else:
		for state in get_children():
			if state is State:
				states[state.name.to_lower()] = state
				state.transitioned.connect(on_state_transition)
	
	if initial_state:
		initial_state.enter()
		current_state = initial_state

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if current_state:
		current_state.on_process(delta)
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.on_physics_process(delta)

func on_state_transition(state : State, new_state_name : String) -> void:
	if state != current_state:
		return
	
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return
	
	if current_state:
		current_state.exit()
	
	new_state.enter()
	
	current_state = new_state
