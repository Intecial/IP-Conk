extends Node2D
class_name LevelManager

signal levelFailed()
signal levelComplete(steps: int)
@export var activeLevelNode: Node2D
@onready var runButton: RunButton = $CanvasLayer/Control/MarginContainer2/Button
@onready var compiler: CompilerController = $CanvasLayer/Compiler
var currentLevel: PackedScene = preload("res://Scenes/Levels/Level13.tscn")
#preload("res://Resources/Commands/Playground.tscn")
var runningLevel: Level
var totalRobots = 0
var completedRobotCounter = 0

func reloadLevel():
	runButton.disabled = false
	_runCurrentLevel()
	_loadRobots()
	
func _loadRobots():
	var robotNodes = get_tree().get_nodes_in_group("Robot")
	totalRobots = len(robotNodes)
	for node in robotNodes:
		var robot: Robot = node as Robot
		robot.global_position = runningLevel.robotSpawnPos.global_position
		robot.rotation = runningLevel.robotSpawnPos.rotation
		if not robot.commandComplete.is_connected(completeRobotSignal):
			robot.commandComplete.connect(completeRobotSignal)


func _runCurrentLevel():
	if (Globals.chosenLevel):
		currentLevel = Globals.chosenLevel
		Globals.chosenLevel = null
	var scene = currentLevel.instantiate()
	activeLevelNode.add_child(scene)
	runningLevel = scene as Level
	compiler.availableCommands = runningLevel.levelCommands
	compiler.initializeAvailableCommands()

func _ready() -> void:
	_runCurrentLevel()
	_loadRobots()

func completeRobotSignal(robot: Robot):
	completedRobotCounter += 1
	if _validateRobotCheckers() and _validateBoxCheckers():
		levelComplete.emit(len(robot.commandIArray))
	else:
		levelFailed.emit()

func _validateBoxCheckers():
	var boxCheckerNodes = get_tree().get_nodes_in_group("BoxChecker")
	if len(boxCheckerNodes):
		for boxCheckerNode in boxCheckerNodes:
			var boxChecker = boxCheckerNode as BoxChecker
			if !boxChecker.checkBox():
				return false
	return true

func _validateRobotCheckers():
	var robotCheckerNodes = get_tree().get_nodes_in_group("RobotChecker")
	if len(robotCheckerNodes):
		for robotCheckerNode in robotCheckerNodes:
			var robotChecker = robotCheckerNode as RobotChecker
			if !robotChecker.checkRobot():
				return false
	return true
