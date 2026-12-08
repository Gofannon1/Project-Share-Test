extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export_category("Movement")
@export var hor_speed : float = 100.0
@export var jump_speed : float = 260
@export var accel_speed : float = 10.0
@export var decel_speed : float = 20.0

var dead : bool = false
var start_position: Vector2 = Vector2.ZERO


func _ready() -> void:
	start_position = global_position


func _physics_process(delta: float) -> void:
	apply_gravity(delta)

	if dead == true:
		velocity.x = 0
		move_and_slide()
		return

	handle_jump()

	var direction := get_direction()
	update_horizontal_velocity(direction)
	update_sprite_flip(direction)
	update_animation(direction)

	move_and_slide()
	

func apply_gravity(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


func handle_jump() -> void:
	# Handle jump.
	if Input.is_action_just_pressed("p2_jump") and is_on_floor():
		velocity.y = -jump_speed
		
		jump_sound.pitch_scale = randf_range(1, 1.5)
		jump_sound.play()


func get_direction() -> float:
	# Calculate direction = -1, 0, 1
	return Input.get_axis("p2_move_left", "p2_move_right")


func update_horizontal_velocity(direction: float) -> void:
	if direction:
		velocity.x = move_toward(velocity.x, direction * hor_speed, accel_speed)
	else:
		velocity.x = move_toward(velocity.x, 0, decel_speed)


func update_sprite_flip(direction: float) -> void:
	# Flip the way that Kevin is facing
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true


func update_animation(direction: float) -> void:
	# Select animation
	if is_on_floor() == true:
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")


func player_death() -> void:
	dead = true
	Engine.time_scale = 0.3
	animated_sprite.play("death")


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == "death":
		Engine.time_scale = 1
		global_position = start_position
		velocity = Vector2.ZERO
		dead = false
		
		
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if dead == false:
		player_death()
		GameManager.lose_life()

		var kevin = get_node_or_null("../Kevin")
		kevin.player_death()
