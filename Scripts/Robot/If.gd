extends RobotState
class_name If

@export var heldNode: Node2D


func Enter():
	var command: Command = RobotStateMachineRef.RobotParent.currentCommand
	var ifNum = command.getCounterValue()
	var thenNum = command.getThenValue()

	if heldNode.get_child_count() and heldNode.get_child(0) is VariableBox:
		if ifNum == (heldNode.get_child(0) as VariableBox).information:
			RobotStateMachineRef.RobotParent.iteration = thenNum - 2 

	await get_tree().create_timer(0.7).timeout
	tweenEnded()
	
func getStateName():
	return "If"

	
func tweenEnded():
	Transition.emit(getStateName(), "Static")
