extends PanelContainer
class_name VarBoxEditor

var info: int = 0

var stringInfo : String = ""
@onready var calcLabel = $MarginContainer/VBoxContainer/MarginContainer/RichTextLabel
@onready var buttonGrid = $MarginContainer/VBoxContainer/GridContainer
var activeBox: VariableBox
func _ready():
	var varBoxes = get_tree().get_nodes_in_group("VarBox")
	for node in varBoxes:
		var varBox = node as VariableBox
		varBox.showEditor.connect(toggleView)
	for i in buttonGrid.get_children():
		(i as Button).button_down.connect(func(): buttonFunction(i))
	updateText()	

func toggleView(box: VariableBox):
	self.visible = true
	stringInfo = str(box.information)
	activeBox = box
	updateText()

func saveBoxInformation():
	activeBox.setInformation(int(stringInfo))
	stringInfo = ""
	updateText()
	activeBox = null
	self.visible = false

func buttonFunction(button: Button):
	if button.name == "Clear":
		stringInfo = ""
	elif button.name == "BackSpace":
		stringInfo = stringInfo.left(stringInfo.length() - 1)
	else:
		stringInfo += button.name
	updateText()


func updateText():
	calcLabel.text = stringInfo
