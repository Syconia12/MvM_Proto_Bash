extends Node

class_name GameTree

@export var starting_scene: PackedScene

var curr_scene: Node


func _ready() -> void:
	add_to_group(GlobalConstants.GAME_TREE_GROUP)
	curr_scene = starting_scene.instantiate()
	$scenes.add_child(curr_scene)

func _process(_delta: float) -> void:
	pass

func change_scene(scene: PackedScene) -> void:
	curr_scene.queue_free()
	curr_scene = scene.instantiate()
	$scenes.add_child(curr_scene)
