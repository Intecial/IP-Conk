extends Control
class_name Command

@export var command : String
var order : int = 0
var commandInformation : String = "I ain't got nothin to say"
var commandResource : CommandResource
@onready var label : RichTextLabel = $MarginContainer/RichTextLabel

signal commandClicked(comImfo: String)

func _ready():
	initialize()

func initializeWithResource(comResource: CommandResource):
	commandResource = comResource
	command = comResource.name
	label.text = comResource.name
	commandInformation = comResource.details

func initialize():
	label.text = command

func _get_drag_data(_at_position: Vector2) -> Variant:
	set_drag_preview(self)
	return self



func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		commandClicked.emit(commandInformation)
