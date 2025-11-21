extends PanelContainer
class_name CompilerRow
var order: int = 0
@export var oddStyleBox : StyleBoxFlat
@export var evenStyleBox : StyleBoxFlat

#signal commandAdded(newCommand: Command)

@onready var panel : Panel = $Panel
@onready var orderLabel : RichTextLabel = $HBoxContainer/PanelContainer2/MarginContainer/RichTextLabel
@onready var commandNodeBox: MarginContainer = $HBoxContainer/PanelContainer/MarginContainer
@onready var activeRowImg: TextureRect = $HBoxContainer/TextureRect
var commandPackedScene : PackedScene = preload("res://Scenes/command.tscn")
func initialize():
	var isEven = order % 2 == 0
	if isEven: 
		panel.add_theme_stylebox_override("panel", evenStyleBox)
	else:
		panel.add_theme_stylebox_override("panel", oddStyleBox)
	if order < 10:
		orderLabel.text = "[b]" +str(0) + str(order)
	else:
		orderLabel.text = "[b]" + str(order)

func setActiveRow():
	activeRowImg.visible = true

func setInactiveRow():
	activeRowImg.visible = false

func reparentNodeToMe(commandNode: Control):
	commandNode.reparent(commandNodeBox)

func clearCommand():
	for i in commandNodeBox.get_children():
		i.queue_free()
