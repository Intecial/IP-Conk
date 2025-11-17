extends Control

var levelSelect = preload("res://LevelSelect.tscn")
func _on_quit_button_down() -> void:
	get_tree().quit()

func _on_play_button_down() -> void:
	get_tree().change_scene_to_packed(levelSelect)
