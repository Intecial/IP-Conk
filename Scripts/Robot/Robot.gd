extends Area2D
class_name Robot


@export var stateMachine : RobotStateMachine

signal toggleUI(robot: Robot)
signal commandComplete(robot: Robot)

var commandArray : Array[String] = []
var iteration = 0
var direction : Vector2 = Vector2.UP

func runCommand():
	var currentState = stateMachine.current_state as RobotState
	currentState.Transition.emit(currentState.getStateName(), "Static")
	runNextCommand()

func runNextCommand():
	var currentState = stateMachine.current_state as RobotState
	if iteration < len(commandArray):
		currentState.Transition.emit(currentState.getStateName(), commandArray[iteration])
		iteration += 1
	else:
		currentState.Transition.emit(currentState.getStateName(), "Complete")
		iteration = 0
		commandComplete.emit(self)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		toggleUI.emit(self as Robot)
