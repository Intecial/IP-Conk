extends RobotState
class_name DropOff
@export var dropLocation : Node2D
@export var boxLocation: Node2D
@export var raycast : RayCast2D

var tween : Tween
var objToDrop: PickUpObj
func getStateName():
	return "DropOff"

func Enter():
	if raycast.is_colliding():
		await get_tree().create_timer(0.7).timeout
		tweenEnded()
	elif boxLocation.get_child_count():
		var box = boxLocation.get_child(0)
		objToDrop = box as PickUpObj
		tween = create_tween()
		tween.tween_property(box, "global_position", dropLocation.global_position, 0.7)
		tween.finished.connect(tweenEnded)
		box.reparent((get_tree().get_first_node_in_group("LevelManager") as LevelManager).activeLevelNode)

func tweenEnded():
	print("DropOff Tween Ended")
	if objToDrop:
		objToDrop.enableCollision()
	Transition.emit(getStateName(), "Static")
