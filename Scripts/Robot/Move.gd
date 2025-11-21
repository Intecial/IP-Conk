extends RobotState
class_name Move

var tween : Tween
var target_pos : Vector2
var starting_pos : Vector2

func getStateName():
	return "Move"

func PhysicsUpdate(_delta):
	var direction = target_pos - RobotStateMachineRef.RobotParent.global_position
	var distance = direction.length()
	if distance > 1:
		var velocity = direction.normalized()  * 150 * _delta
		RobotStateMachineRef.RobotParent.position += velocity
	else:
		tweenEnded()

func bodyCollided():
	RobotStateMachineRef.RobotParent.global_position = starting_pos
	tweenEnded()
	pass
	
func Update(_delta):
	pass
	
func Enter():
	var command: Command = RobotStateMachineRef.RobotParent.currentCommand
	var counter : int = command.getCounterValue()
	starting_pos = RobotStateMachineRef.RobotParent.global_position
	target_pos  = RobotStateMachineRef.RobotParent.position + (64 * RobotRef.direction * counter)
	print(target_pos)
	#tween = create_tween()
	#tween.tween_property(RobotStateMachineRef.RobotParent, "position", target_pos, 0.7)
	#tween.finished.connect(tweenEnded)

func tweenEnded():
	print("Move Tween Ended")
	Transition.emit(getStateName(), "Static")
	
func Exit():
	pass

func _on_area_2d_body_entered(_body: Node2D) -> void:
	bodyCollided()

func _on_area_2d_area_entered(_body: Node2D) -> void:
	bodyCollided()
