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

func Exit():
	timer.stop()

func nextCommand():
	print("How Many Times am I called?")
	print("Static Running Next Command")
	timer.stop()
	RobotStateMachineRef.RobotParent.runNextCommand()
