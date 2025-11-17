extends VBoxContainer
class_name CodeBox

var commandPackedScene : PackedScene = preload("res://Scenes/command.tscn")
var commandArray : Array[Command] = []
var childrenArr : Array[Node] = []

func _ready():
	childrenArr = get_children()
	initializeRows()

func initializeRows():
	var iteration = 0
	for i in get_children():
		i.order = iteration
		iteration += 1
		i.initialize()

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if data in getAllCommand():
		return false
	return data is Command
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var commandScene = commandPackedScene.instantiate()
	var command : Command = data as Command
	var newCommand : Command = commandScene as Command
	newCommand.command = command.command
	newCommand.order = len(commandArray)
	add_child(commandScene)
	commandScene.initialize()
	(childrenArr[len(commandArray)] as CompilerRow).reparentNodeToMe(commandScene)
	commandArray.append(newCommand)

func _on_grid_container_remove_command_at(order: int) -> void:
	for command in commandArray:
		if command.order == order:
			commandArray.erase(command)
	reorder()

func reorder():
	var iteration = 0
	for command in commandArray:
		command.order = iteration
		(childrenArr[iteration] as CompilerRow).reparentNodeToMe(command)
#		Reorder the foking commands
		iteration += 1

func clearChildren():
	for child in get_children():
		var compilerChild : CompilerRow = child as CompilerRow
		compilerChild.clearCommand()
	commandArray = []

func arrayStringToCommand(arrayString : Array[String]):
	for string in arrayString:
		var commandScene = commandPackedScene.instantiate()
		var command = commandScene as Command
		command.command = string
		command.order = len(commandArray)
		add_child(commandScene)
		(childrenArr[len(commandArray)] as CompilerRow).reparentNodeToMe(commandScene)
		commandArray.append(command)

func getAllCommand():
	var commandArr : Array = []
	for i in get_children():
		var compilerRow : CompilerRow = i as CompilerRow
		if compilerRow.commandNodeBox.get_child(0):
			commandArr.append(compilerRow.commandNodeBox.get_child(0))
	return commandArr
