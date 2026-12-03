extends Area2D

@export var speed: float = 800.0

func _physics_process(delta):
	var target_x: float = get_viewport().get_mouse_position().x
	position.x = move_toward(position.x, target_x, speed * delta)
	
	# keep basket within the screen 
	var viewport := get_viewport().get_visible_rect()
	position.x = clamp(position.x, 0.0, viewport.size.x)
