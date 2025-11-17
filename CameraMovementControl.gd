extends Camera2D
class_name CameraMovementControl

var direction : Vector2 = Vector2.ZERO
@export var cameraMoveSpeed : float = 150.0

var viewPort

func _ready() -> void:
	viewPort = get_viewport_rect()
	var viewPortX = viewPort.size.x
	var viewPortY = viewPort.size.y
	global_position = Vector2(viewPortX / 2, viewPortY / 2)

func processInput():
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1

func _process(delta):
	direction = Vector2.ZERO
	processInput()
	
	var viewport_size = viewPort.size

	position.x = clamp(position.x, 0, viewport_size.x)
	position.y = clamp(position.y, 0, viewport_size.y)

	if direction != Vector2.ZERO:
		direction = direction.normalized()
	position += direction * cameraMoveSpeed * delta
