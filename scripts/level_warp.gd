extends Area2D

var body_inside : Node2D = null


func _on_body_entered(body: Node2D) -> void:
	body_inside = body

func _on_body_exited(body: Node2D) -> void:
	body_inside = null	


func _process(delta: float) -> void:
	if body_inside != null and (Input.is_action_just_pressed("p1_action") or Input.is_action_just_pressed("p2_action")):
		body_inside.global_position = get_tree().current_scene.get_node("TeleportMarker").global_position		
