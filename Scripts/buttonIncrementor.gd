extends HBoxContainer
class_name NumberCounter

@onready var numberLabel: RichTextLabel = $RichTextLabel3
var number: int = 1

func _ready():
	updateText()
func increaseNumber():
	number += 1
	updateText()

func updateText():
	numberLabel.text = str(number)

func decreaseNumber():
	if number - 1 > 0:
		number -= 1
	updateText()
