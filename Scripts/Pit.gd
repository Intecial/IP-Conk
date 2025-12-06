extends Area2D
class_name Pit


func checkPit(area: Area2D):
	if area is Robot:
		area.queue_free()
		return true
	return false

func _on_area_entered(area: Area2D) -> void:
	checkPit(area)
