extends PanelContainer
class_name FailedPanel

var levelManager : LevelManager
func _ready():
	levelManager = get_tree().get_first_node_in_group("LevelManager") as LevelManager
	levelManager.levelFailed.connect(onLevelFailed)

func onLevelFailed() -> void:
	self.visible = true

func _on_level_select_button_down() -> void:
	levelManager.reloadLevel()
	self.visible = false
