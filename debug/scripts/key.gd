extends CharacterBody2D

@export var interactable_area : InteractableArea
var follow : bool = false
@export var player : CharacterBody2D
@export var SPEED : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable_area.interacted.connect(collect_key)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if (follow):
		var motion = Vector2.ZERO
		motion += position.direction_to(player.position)
		velocity = motion * SPEED
		print(velocity)
		move_and_slide()

func collect_key() -> void:
	self.remove_child(interactable_area)
	follow = true
