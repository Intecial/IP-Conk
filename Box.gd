extends PickUpObj
class_name Box

@export var boxInformation = "Yellow"
@export var color : Color

@onready var boxSprite : Sprite2D = $Sprite2D

func _ready() -> void:
	boxSprite.modulate = color
	pass
