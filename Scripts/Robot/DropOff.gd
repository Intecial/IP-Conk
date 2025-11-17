extends RobotState
class_name DropOff
@export var dropLocation : Node2D
@export var boxLocation: Node2D

var tween : Tween
var objToDrop: PickUpObj
func getStateName():
	return "DropOff"

func Enter():
	if boxLocation.get_child_count():
		var box = boxLocation.get_child(0)
		objToDrop = box as PickUpObj
		tween = create_tween()
		tween.tween_property(box, "global_position", dropLocation.global_position, 0.7)
		tween.finished.connect(tweenEnded)
		box.reparent(get_tree().root.get_child(0))

func tweenEnded():
	objToDrop.enableCollision()
	Transition.emit(getStateName(), "Static")
