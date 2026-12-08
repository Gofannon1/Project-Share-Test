extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.dead == false:
		body.player_death()
		GameManager.lose_life()
