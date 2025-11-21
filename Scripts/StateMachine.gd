extends Node
class_name StateMachine

@export var initial_state : State 

var current_state : State
var states : Dictionary = {}

func _ready():
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.Transition.connect(on_child_transitioned)

	if initial_state:
		current_state = initial_state
		initial_state.Enter()

func _process(delta):
	if current_state:
		current_state.Update(delta)
		
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.PhysicsUpdate(delta)

func on_child_transitioned(state: String, new_state_name: String):
	print(state.to_lower() + " " + new_state_name.to_lower())
	if state.to_lower() != current_state.name.to_lower():
		return
	
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return

	if current_state:
		current_state.Exit()

	new_state.Enter()
	current_state = new_state
