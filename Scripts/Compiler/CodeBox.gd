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
		i.order = iteration + 1
		iteration += 1
		i.initialize()

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if data in getAllCommand():
		return false
	return data is Command

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var dupedCommand = _createCommand(data as Command, len(commandArray))

func _createCommand(originalCommand: Command, order: int):
	var dupedCommandScene = commandPackedScene.instantiate()
	var dupedCommand : Command = dupedCommandScene as Command
	
	add_child(dupedCommandScene)
	dupedCommand.order = order
	dupedCommand.numberCounter.number = originalCommand.numberCounter.number
	dupedCommand.ifElseCounter.number = originalCommand.ifElseCounter.number
	
	dupedCommand.commandResource = originalCommand.commandResource
	dupedCommand.initialize()
	
	_reparentCommand(dupedCommandScene)
	commandArray.append(dupedCommand)
	return dupedCommand

func _reparentCommand(commandScene: Control):
	(childrenArr[len(commandArray)] as CompilerRow).reparentNodeToMe(commandScene)
	return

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
		iteration += 1

func clearChildren():
	for child in get_children():
		var compilerChild : CompilerRow = child as CompilerRow
		compilerChild.clearCommand()
	commandArray = []

func robotToCompiler(robotCommandArray: Array[Command]):
	for command in robotCommandArray:
		_createCommand(command, command.order)

func setActiveChild(iteration: int):
	deactivateAllRow()
	(get_children()[iteration] as CompilerRow).setActiveRow()

func deactivateAllRow():
	for child in get_children():
		(child as CompilerRow).setInactiveRow() 

func getAllCommand():
	var commandArr : Array[Command] = []
	for i in get_children():
		var compilerRow : CompilerRow = i as CompilerRow
		if compilerRow.commandNodeBox.get_child_count() > 0 and compilerRow.commandNodeBox.get_child(0):
			commandArr.append(compilerRow.commandNodeBox.get_child(0))
	return commandArr
