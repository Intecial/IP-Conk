extends Node


var chosenLevel : PackedScene
var defaultCommands: Array[CommandResource] = [
	preload("res://Resources/Commands/RotateCCW.tres"),
	preload("res://Resources/Commands/RotateCW.tres"),
	preload("res://Resources/Commands/Move.tres"),
	preload("res://Resources/Commands/DropOff.tres"),
	preload("res://Resources/Commands/PickUp.tres"),
	preload("res://Resources/Commands/Flip.tres"),
	preload("res://Resources/Commands/GoTo.tres"),
	preload("res://Resources/Commands/If.tres"),
]
