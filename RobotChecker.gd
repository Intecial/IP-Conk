extends Area2D
class_name RobotChecker
@export var color : Color

@onready var boxSprite : Sprite2D = $Sprite2D

func _ready() -> void:
	boxSprite.modulate = color
	pass

func checkRobot():
	for i in self.get_overlapping_areas():
		if i is Robot:
			return true
	return false


func _on_area_entered(area: Area2D) -> void:
	if area is Robot:
		var rob = area as Robot
		rob.forceComplete()
