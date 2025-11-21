extends RobotState
class_name RotateCW

var tween : Tween
@export var collision: CollisionShape2D

func PhysicsUpdate(_delta):
#	Move Right till it collides with something
	pass

func Update(_delta):
	pass
	
func Enter():
	collision.disabled = true
	RobotRef.direction = RobotRef.direction.rotated(deg_to_rad(90))
	tween = create_tween()
	tween.tween_property(RobotStateMachineRef.RobotParent, "rotation_degrees", 90.0, 0.7).as_relative()
	tween.finished.connect(tweenEnded)

func tweenEnded():
	print("RotateCW Tween Ended")
	tween.finished.disconnect(tweenEnded)
	Transition.emit(getStateName(), "Static")
	

func getStateName():
	return "RotateCW"

func Exit():
	collision.disabled = false
	#Transition.emit(self.getStateName(), "Static")
	pass
