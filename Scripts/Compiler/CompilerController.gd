extends Control
class_name CompilerController

@onready var commandBox : CodeBox = $Panel/MarginContainer/HBoxContainer/PanelContainer2/MarginContainer/CommandBox
@onready var commandChoices : RemoveCodeBox = $Panel/MarginContainer/HBoxContainer/PanelContainer/MarginContainer/GridContainer
@onready var comInfoLabel: RichTextLabel = $Panel/MarginContainer/HBoxContainer/PanelContainer3/VBoxContainer/MarginContainer/RichTextLabel

var commandPackedScene : PackedScene = preload("res://Scenes/command.tscn")
@export var availableCommands: Array[CommandResource] = []
var activeRobot : Robot

func _ready() -> void:
	var robotNodes = get_tree().get_nodes_in_group("Robot")
	for node in robotNodes: 
		var robot : Robot = node as Robot
		robot.toggleUI.connect(toggleView)

	initializeAvailableCommands()
		
func initializeAvailableCommands():
	for availCommand in availableCommands:
		var newCommand = commandPackedScene.instantiate() as Command
		commandChoices.add_child(newCommand) 
		newCommand.initializeWithResource(availCommand)
		newCommand.commandClicked.connect(updateTextInformation)

func toggleView(robot: Robot):
	self.visible = true
	activeRobot = robot
	loadFromRobot(robot)

#func getSteps():
	#return 

func closeView() -> void:
	self.visible = false
#	Save new data to Robot
	var newCommands = commandToArrayString()
	activeRobot.commandArray = newCommands
	activeRobot = null
	commandBox.clearChildren()

func loadFromRobot(robot : Robot):
	commandBox.clearChildren()
	commandBox.arrayStringToCommand(robot.commandArray)

func commandToArrayString() -> Array[String]:
	var arrayString : Array[String] = []
	for command in commandBox.commandArray:
		arrayString.append(command.command)
	return arrayString

func _on_button_button_down() -> void:
	for i in commandBox.commandArray:
		print(str((i as Command).order) + " " + (i as Command).command)

func updateTextInformation(comInfo: String):
	comInfoLabel.text = "[b]" + comInfo
