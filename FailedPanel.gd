extends PanelContainer
class_name FailedPanel

func _ready():
	var firstNode = get_tree().root.get_child(0)
	if firstNode is Level:
		firstNode.levelFailed.connect(onLevelFailed)

func onLevelFailed() -> void:
	self.visible = true

func _on_level_select_button_down() -> void:
	get_tree().reload_current_scene()
