extends RobotState
class_name PickUp

@export var raycast : RayCast2D
@export var boxLocation: Node2D

var tween : Tween
func getStateName():
	return "PickUp"

func Enter():
	if raycast.is_colliding() and (raycast.get_collider() as Node2D).is_in_group("PickUpObject"):
		(raycast.get_collider() as PickUpObj).disableCollision()
		tween = create_tween()
		tween.tween_property(raycast.get_collider(), "position", Vector2.ZERO, 0.7)
		tween.finished.connect(tweenEnded)
		raycast.get_collider().reparent(boxLocation)
	else:
		await get_tree().create_timer(0.7).timeout
		tweenEnded()

func tweenEnded():
	tween.finished.disconnect(tweenEnded)
	Transition.emit(getStateName(), "Static")
