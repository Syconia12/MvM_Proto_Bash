extends CharacterBody2D

@export var interactable_area : InteractableArea
@export var debug_name : String = "slime"
@export var player : CharacterBody2D

signal NPC_spoken
var key_spawned : bool = false

func _ready() -> void:
	self.debug_name = "slime"
	interactable_area.interacted.connect(interact_me)

func _physics_process(delta: float) -> void:
	pass

func interact_me() -> void:
	if (!key_spawned):
		NPC_spoken.emit()
		key_spawned = true
		$RichTextLabel.visible = true
		await get_tree().create_timer(10.0).timeout
		$RichTextLabel.visible = false
	else:
		if(player.key):
			$RichTextLabel.text = "Thanks for key!"
			$RichTextLabel.visible = true
			await get_tree().create_timer(10.0).timeout
			$RichTextLabel.visible = false
		else:
			$RichTextLabel.text = "Where key?"
			$RichTextLabel.visible = true
			await get_tree().create_timer(10.0).timeout
			$RichTextLabel.visible = false
	
	
