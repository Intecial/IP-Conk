extends Area2D
class_name PickUpObj

@export var collisionShape: CollisionShape2D

func disableCollision():
	collisionShape.disabled = true

func enableCollision():
	collisionShape.disabled = false
