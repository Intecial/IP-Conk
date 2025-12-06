extends VBoxContainer
class_name RemoveCodeBox

signal removeCommandAt(order: int)

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	
	if data in get_children():
		return false
	return data is Command
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var commandToRemove : Command = data as Command
	removeCommandAt.emit(commandToRemove.order)
	data.queue_free()

func clearChildren():
	for child in get_children():
		child.queue_free()
