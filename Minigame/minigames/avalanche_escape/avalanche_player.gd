class_name AvalanchePlayer
extends CharacterBody2D

@export var max_speed: float = 420.0
@export var acceleration: float = 1200.0
@export var friction: float = 1400.0
@export var bounds_left: float = 80.0
@export var bounds_right: float = 1200.0

var input_enabled: bool = true

func reset_motion() -> void:
	velocity = Vector2.ZERO
	input_enabled = true


func disable_input() -> void:
	input_enabled = false
	velocity = Vector2.ZERO


func _physics_process(delta: float) -> void:
	var dir: float = 0.0
	if input_enabled:
		var target_x: float = get_viewport().get_mouse_position().x
		var distance: float = target_x - global_position.x
		if absf(distance) > 8.0:
			dir = signf(distance)
		if dir != 0.0:
			velocity.x = move_toward(velocity.x, dir * max_speed, acceleration * delta)
		else:
			velocity.x = move_toward(velocity.x, 0.0, friction * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
	move_and_slide()
	global_position.x = clamp(global_position.x, bounds_left, bounds_right)
