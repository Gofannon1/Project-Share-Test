extends Control

@onready var play_button: TextureButton = $PlayButton
@onready var quit_button: TextureButton = $QuitButton


func _ready() -> void:
	play_button.focus_neighbor_right = quit_button.get_path()
	quit_button.focus_neighbor_left = play_button.get_path()
	
	play_button.grab_focus()

func _on_play_button_pressed() -> void:
	LevelTransition.change_scene_to_file("res://scenes/back_story.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
