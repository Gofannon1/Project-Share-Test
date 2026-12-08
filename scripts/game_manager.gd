extends Node2D

var lives : int = 5
var coins : int = 0
var current_level : int = 1

func add_coins(amount: int) -> void:
	coins += amount


func _heart(number: int) -> AnimatedSprite2D:
	return get_tree().current_scene.get_node("HUD/Life%d" % number)
	
	
func lose_life() -> void:
	if lives == 5:
		lives -= 1
		_heart(5).visible = false
	elif lives == 4:
		lives -= 1
		_heart(4).visible = false
	elif lives == 3:
		lives -= 1
		_heart(3).visible = false
	elif lives == 2:
		lives -= 1
		_heart(2).visible = false
	elif lives == 1: 
		lives -= 1
		_heart(1).visible = false
		LevelTransition.call_deferred("change_scene_to_file", "res://scenes/game_over_retry.tscn")

func gain_life() -> void:
	lives += 1
	if lives == 5:
		_heart(5).visible = true
	elif lives == 4:
		_heart(4).visible = true
	elif lives == 3:
		_heart(3).visible = true
	elif lives == 2:
		_heart(2).visible = true
	else:
		_heart(1).visible = true
