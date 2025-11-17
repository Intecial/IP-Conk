extends PanelContainer
class_name CompletionPanel

var levelSelect = preload("res://LevelSelect.tscn")
@onready var stepLabel : RichTextLabel = $VBoxContainer/PanelContainer/VBoxContainer/RichTextLabel2
func _ready():
	var firstNode = get_tree().root.get_child(0)
	if firstNode is Level:
		firstNode.levelComplete.connect(onLevelComplete)

func onLevelComplete(steps: int) -> void:
	self.visible = true
	stepLabel.text =  "You finish the level in [b]"+ str(steps) + "[/b] steps"
	pass # Replace with function body.


func _on_level_select_button_down() -> void:
	levelSelect = load("res://LevelSelect.tscn")
	get_tree().change_scene_to_packed(levelSelect)
