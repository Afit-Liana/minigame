extends Sprite2D

var turning:bool = true

var growing:bool = false
var growing_bigger:bool = false

func _process(_delta) -> void:
	# rotate arrow from -140 to -40 degrees (left to right)
	if turning:
		self.position = Vector2(640,630)
		self.centered = false
		self.offset = Vector2(150,-254)

		var mouse_position: Vector2 = get_viewport().get_mouse_position()
		var aim_direction: Vector2 = mouse_position - self.position
		var aim_angle: float = rad_to_deg(aim_direction.angle())
		self.rotation_degrees = clampf(aim_angle, -140.0, -40.0)
			
	# scale arrow from 0.1 to 0.2
	if growing:
		var difficulty: float = GameManager.minigame_manager.difficulty_scale
		self.position = Vector2(640,570)
		self.centered = true
		self.offset = Vector2(0,0)
		
		if growing_bigger:
			self.global_scale = self.global_scale + Vector2(0.002,0.002)*difficulty
		else: 
			self.global_scale = self.global_scale - Vector2(0.002,0.002)*difficulty
			
		if self.scale.length() > 0.28284:
			growing_bigger = false
		
		if self.scale.length() < 0.14142:
			growing_bigger = true
			
