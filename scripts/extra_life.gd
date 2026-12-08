extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	if GameManager.lives == 5:
		pass
	else:
		animation_player.play("pickup")
		GameManager.gain_life()
