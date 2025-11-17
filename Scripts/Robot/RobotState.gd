extends State
class_name RobotState

var RobotStateMachineRef : RobotStateMachine
var RobotRef : Robot
func _ready():
	RobotStateMachineRef = get_parent() as RobotStateMachine
	RobotRef = RobotStateMachineRef.RobotParent as Robot
func getStateName():
	pass
