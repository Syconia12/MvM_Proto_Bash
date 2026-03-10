extends CharacterBody2D


class_name Player

var is_right : bool = true
var key : bool = false

@export var constant_stats : Node
@export var interactable_mon : InteractableAreaMonitor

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
	
	if (interactable_mon.interactables.size() > 0):
		$on_head_text.visible = true
		if (Input.is_action_just_pressed("interact")):
			if (interactable_mon.interactables[0].get_parent().name == "Key"):
				key = true
			interactable_mon.interact()
			
	else:
		$on_head_text.visible = false
