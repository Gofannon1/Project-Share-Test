extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

var scene_to_load : String
var colour_rec_tween : Tween


func change_scene_to_file(scene_path: String) -> void:
	if colour_rec_tween != null:
		colour_rec_tween.kill()
	
	scene_to_load = scene_path
	
	colour_rec_tween = create_tween().set_trans(Tween.TRANS_SINE)
	colour_rec_tween.tween_property(color_rect, "modulate:a", 1.0, 0.3).connect("finished", _load_new_scene)
	colour_rec_tween.chain().tween_property(color_rect, "modulate:a", 0.0, 0.5)

func _load_new_scene() -> void:
	get_tree().call_deferred("change_scene_to_file", scene_to_load)
	
