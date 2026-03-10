extends ColorRect


@export_file("*.tscn") var next_scene: String

var game_tree: GameTree


func _ready() -> void:
	game_tree = get_tree().get_first_node_in_group(GlobalConstants.GAME_TREE_GROUP)

func _process(_delta: float) -> void:
	pass

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == 1:
		game_tree.change_scene(load(next_scene))
