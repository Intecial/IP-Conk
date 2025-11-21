extends RobotState
class_name Subtract
@export var heldNode: Node2D


func Enter():
	var command: Command = RobotStateMachineRef.RobotParent.currentCommand

	if heldNode.get_child_count() and heldNode.get_child(0) is VariableBox:
		var boxNum :int = (heldNode.get_child(0) as VariableBox).information
		(heldNode.get_child(0) as VariableBox).setInformation(boxNum -  command.getCounterValue())
	
	await get_tree().create_timer(0.7).timeout
	tweenEnded()
	
func getStateName():
	return "Subtract"

	
func tweenEnded():
	Transition.emit(getStateName(), "Static")
