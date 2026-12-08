extends Area2D

@export_multiline var message_text: String = "Placeholder"

@onready var message: Label = $Message

func _on_body_entered(body: Node2D) -> void:
	message.text = message_text

func _on_body_exited(body: Node2D) -> void:
	message.text = ""
