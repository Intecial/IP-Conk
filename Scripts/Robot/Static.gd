extends RobotState
class_name Static

@onready var timer : Timer = $Timer

func _ready():
	timer.timeout.connect(nextCommand)
	super._ready()
	
func getStateName():
	return "Static"
	
func Enter():
	timer.start(1)

func nextCommand():
	timer.stop()
	RobotStateMachineRef.RobotParent.runNextCommand()
