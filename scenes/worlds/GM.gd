extends Node

var has_key : bool = false
var key_spawned : bool = false

@export var NPC : CharacterBody2D;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NPC.NPC_spoken.connect(spawn_key)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_key() -> void:
	$Key.visible = true
	$Key.process_mode = Node.PROCESS_MODE_INHERIT
