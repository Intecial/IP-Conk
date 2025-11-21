extends TextureButton
class_name RunButton

@export var robot : Robot
var iteration = 0
var commandArr : Array[String] = ["RotateCW", "RotateCCW", "RotateCW"]

func _on_button_down() -> void:
	var robots = get_tree().get_nodes_in_group("Robot")
	for i in robots:
		i.runCommand()
	self.disabled = true
