extends Control


func _on_start_pressed() -> void:
	print("Game Started")
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_options_pressed() -> void:
	print("Options Opened")
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_events_pressed() -> void:
	print("Events Opened, should fetch here")
	get_tree().change_scene_to_file("res://gacha_scene.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
