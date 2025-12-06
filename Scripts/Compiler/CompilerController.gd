extends Control
class_name CompilerController

@onready var commandBox : CodeBox = $PanelContainer2/MarginContainer/HBoxContainer/CodeLines/MarginContainer/CommandBox
@onready var commandChoices : RemoveCodeBox = $PanelContainer2/MarginContainer/HBoxContainer/PanelContainer/MarginContainer/VBoxContainer/CodeChoices/GridContainer
@onready var comInfoLabel: RichTextLabel = $PanelContainer2/MarginContainer/HBoxContainer/PanelContainer/MarginContainer/VBoxContainer/Description/VBoxContainer/MarginContainer/RichTextLabel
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
	commandChoices.clearChildren()
	for availCommand in availableCommands:
		_createCommandChoice(availCommand)
		
func _createCommandChoice(commandToCreate: CommandResource):
	var newCommand = commandPackedScene.instantiate() as Command
	commandChoices.add_child(newCommand) 
	newCommand.counterDisable = true
	newCommand.commandResource = commandToCreate
	newCommand.initialize()
	newCommand.commandClicked.connect(updateTextInformation)


func toggleView(robot: Robot):
	self.visible = true
	activeRobot = robot
	loadFromRobot(robot)

#func getSteps():
	#return 
# Save To Robot
func closeView() -> void:
	self.visible = false
#	Save new data to Robot
	var newCommands = commandBox.commandArray.duplicate(true)
	activeRobot.commandIArray = newCommands
	activeRobot = null

func loadFromRobot(robot : Robot):
	commandBox.clearChildren()
	commandBox.robotToCompiler(robot.commandIArray)

#func commandToArrayString() -> Array[Command]:
	#var arrayString : Array[String] = []
	#for command in commandBox.commandArray:
		#arrayString.append(command.command)
	#return arrayString

func _on_button_button_down() -> void:
	for i in commandBox.commandArray:
		print(str((i as Command).order) + " " + (i as Command).command)

func updateTextInformation(comInfo: String):
	comInfoLabel.text = "[b]" + comInfo
