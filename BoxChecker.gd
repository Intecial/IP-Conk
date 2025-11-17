extends Area2D
class_name BoxChecker
 
var isCorrect : bool = false
@export var requirement = "Yellow"
@onready var slot: Node2D = $Slot
@export var color : Color

@onready var boxSprite : Sprite2D = $Sprite2D

func _ready() -> void:
	boxSprite.modulate = color
	pass

func checkBox():
	for i in self.get_overlapping_areas():
		print((i as Box).boxInformation )
		print((i as Box).boxInformation == requirement)
		if i is Box and (i as Box).boxInformation == requirement:
			return true
	return false
