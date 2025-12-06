extends Node2D
class_name Level

@export var levelName: String
@export var levelDetails: String
@export var robotSpawnPos : Node2D
@export var levelCommands: Array[CommandResource] = Globals.defaultCommands
#signal levelFailed()
#signal levelComplete(steps: int)
#
#var totalRobots = 0
#var completedRobotCounter = 0
#
#func reloadLevel():
	#pass
#
#func _ready() -> void:
	#var robotNodes = get_tree().get_nodes_in_group("Robot")
	#totalRobots = len(robotNodes)
	#for node in robotNodes:
		#var robot: Robot = node as Robot
		#robot.commandComplete.connect(completeRobotSignal)
#
#
#func completeRobotSignal(robot: Robot):
	#completedRobotCounter += 1
	#if validateRobotCheckers() and validateBoxCheckers():
		#levelComplete.emit(len(robot.commandArray))
	#else:
		#levelFailed.emit()
#
#func validateBoxCheckers():
	#var boxCheckerNodes = get_tree().get_nodes_in_group("BoxChecker")
	#if len(boxCheckerNodes):
		#for boxCheckerNode in boxCheckerNodes:
			#var boxChecker = boxCheckerNode as BoxChecker
			#if !boxChecker.checkBox():
				#return false
	#return true
#
#func validateRobotCheckers():
	#var robotCheckerNodes = get_tree().get_nodes_in_group("RobotChecker")
	#if len(robotCheckerNodes):
		#for robotCheckerNode in robotCheckerNodes:
			#var robotChecker = robotCheckerNode as RobotChecker
			#if !robotChecker.checkRobot():
				#return false
	#return true
