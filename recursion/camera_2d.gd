extends Node2D

func _process(delta: float) -> void:
	if !$"../CanvasLayer/LineEdit".is_editing():
		if Input.is_key_pressed(KEY_A):
			position.x -= 10 * (1/scale.x)
		if Input.is_key_pressed(KEY_D):
			position.x += 10 * (1/scale.x)
		if Input.is_key_pressed(KEY_W):
			position.y -= 10 * (1/scale.x)
		if Input.is_key_pressed(KEY_S):
			position.y += 10 * (1/scale.x)
		if Input.is_key_pressed(KEY_E):
			scale += Vector2(0.02,0.02) * scale.x
		if Input.is_key_pressed(KEY_Q):
			scale -= Vector2(0.02,0.02) * scale.x
		if Input.is_key_pressed(KEY_R):
			scale = Vector2(0.25,0.25)
			position = Vector2(0,0)
		if Input.is_key_pressed(KEY_F):
			$"../CanvasLayer/A Slider".value = 1
			$"../CanvasLayer/B Slider".value = 1
			$"../CanvasLayer/C Slider".value = 1
			$"../CanvasLayer/D Slider".value = 2
			$"../CanvasLayer/E Slider".value = 1
			$"../CanvasLayer/R Options".selected = 0
			$"../CanvasLayer/G Options".selected = 1
			$"../CanvasLayer/B Options".selected = 2
		if Input.is_action_just_pressed("H"):
			if $"../CanvasLayer".visible:
				$"../CanvasLayer".visible = false
			else:
				$"../CanvasLayer".visible = true
	
	$"../Mandelbrot".material.set("shader_parameter/offset",position / Vector2(1152,648))
	$"../Mandelbrot".material.set("shader_parameter/zoom",scale)
