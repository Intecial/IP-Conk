extends PanelContainer
class_name LevelDetailsController

@onready var levelNameLabel: RichTextLabel = $MarginContainer/PanelContainer/VBoxContainer/MarginContainer/RichTextLabel
@onready var levelDetailsLabel: RichTextLabel = $MarginContainer/PanelContainer/VBoxContainer/MarginContainer3/MarginContainer/RichTextLabel

var levelManagerScene: PackedScene = load("res://Scenes/LevelManagerScene.tscn")
var levelPS: PackedScene

func clearDetails():
	levelNameLabel.text = ""
	levelDetailsLabel.text = ""
	levelPS = null

func initializeDetails(levelNode: LevelNode):
	self.visible = true
	levelPS = levelNode.levelScene
	var level: Level = levelPS.instantiate() as Level
	levelNameLabel.text ="[center][b]" + level.levelName
	levelDetailsLabel.text = "[center][b]" + level.levelDetails

func _on_button_button_down() -> void:
	Globals.chosenLevel = levelPS
	get_tree().change_scene_to_packed.call_deferred(levelManagerScene)
	pass # Replace with function body.
