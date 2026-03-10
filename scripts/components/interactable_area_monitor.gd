extends Area2D

class_name InteractableAreaMonitor

var interactables: Array[InteractableArea]

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func interact() -> void:
	if len(interactables) > 0:
		interactables[0].interacted.emit()

func _on_area_entered(area: Area2D) -> void:
	interactables.append(area)

func _on_area_exited(area: Area2D) -> void:
	interactables.remove_at(interactables.find(area))
