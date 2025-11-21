extends Control
class_name Command

@export var command : String
var order : int = 0
var commandInformation : String = "I ain't got nothin to say"
var commandResource : CommandResource = load("res://Resources/Commands/Unknown.tres")
var counterDisable : bool = true

@onready var label : RichTextLabel = $MarginContainer/HBoxContainer/RichTextLabel
@onready var counter: Control = $MarginContainer/HBoxContainer/HBoxContainer
@onready var numberCounter: NumberCounter = $MarginContainer/HBoxContainer/HBoxContainer
@onready var thenLabel: RichTextLabel = $MarginContainer/HBoxContainer/RichTextLabel2
@onready var ifElseCounter: NumberCounter = $MarginContainer/HBoxContainer/HBoxContainer2
signal commandClicked(comImfo: String)

func _ready():
	initialize()
	if counterDisable:
		hideCounter()

func showIfElse():
	thenLabel.visible = true
	ifElseCounter.visible = true


func hideIfElse():
	thenLabel.visible = false
	ifElseCounter.visible = false

func hideCounter():
	counter.visible = false

func showCounter():
	counter.visible = true

func getCounterValue():
	return numberCounter.number

func getThenValue():
	return ifElseCounter.number

func initialize():
	command = commandResource.name
	label.text = commandResource.name
	commandInformation = commandResource.details
	if commandResource.useCounter:
		showCounter()
		numberCounter.updateText()
	elif commandResource.name == "If":
		showCounter()
		showIfElse()
		numberCounter.updateText()
		ifElseCounter.updateText()
	else:
		hideCounter()

func _get_drag_data(_at_position: Vector2) -> Variant:
	var preview: Control = self.duplicate() as Control
	set_drag_preview(preview)
	preview.commandResource = commandResource
	preview.initialize()
	return self

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		commandClicked.emit(commandInformation)
