extends RobotState

func Enter():
	var command: Command = RobotStateMachineRef.RobotParent.currentCommand
	var counter : int = command.getCounterValue()
	RobotStateMachineRef.RobotParent.iteration = counter - 2 
	
	await get_tree().create_timer(0.7).timeout
	tweenEnded()
	
func getStateName():
	return "GoTo"

	
func tweenEnded():
	Transition.emit(getStateName(), "Static")
