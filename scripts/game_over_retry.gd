extends Control

@onready var retry_button: TextureButton = $RetryButton
@onready var quit_button: TextureButton = $QuitButton


func _ready() -> void:
	retry_button.focus_neighbor_right = quit_button.get_path()
	quit_button.focus_neighbor_left = retry_button.get_path()
	
	retry_button.grab_focus()
	
	
func _on_retry_button_pressed() -> void:
	GameManager.lives = 5
	Engine.time_scale = 1
	LevelTransition.change_scene_to_file("res://scenes/level_1.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
