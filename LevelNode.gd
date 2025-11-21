extends Area2D
class_name LevelNode

var levelScene : PackedScene

@export var levelName :String
@export var details :String

signal levelClicked(levelNode: LevelNode)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		#get_tree().change_scene_to_packed(levelScene)
		levelClicked.emit(self)
