extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _on_body_entered(body: Node2D) -> void:
	
	var kevin = body.get_parent().get_node_or_null("Kevin")
	kevin.start_position = global_position
	
	var calum = body.get_parent().get_node_or_null("Calum")
	calum.start_position = global_position
	
	animation_player.play("pickup")
