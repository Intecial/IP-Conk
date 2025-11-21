extends PickUpObj
class_name VariableBox

var information: int = 0
@onready var infoLabel: RichTextLabel = $MarginContainer/RichTextLabel
signal showEditor(box: VariableBox)


func _ready():
	setInformation(1)

func setInformation(num: int):
	information = num
	updateText()

func updateText():
	infoLabel.text = "[center]" + str(information)
	pass


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		showEditor.emit(self as VariableBox)
