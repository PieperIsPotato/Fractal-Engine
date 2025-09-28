extends ColorRect

func _process(delta: float) -> void:
	var A = $"../CanvasLayer/A Slider".value
	var B = $"../CanvasLayer/B Slider".value
	var C = $"../CanvasLayer/C Slider".value
	var D = $"../CanvasLayer/D Slider".value
	var E = $"../CanvasLayer/E Slider".value
	var Rq = $"../CanvasLayer/R Options".selected
	var Gq = $"../CanvasLayer/G Options".selected
	var Bq = $"../CanvasLayer/B Options".selected
	
	material.set("shader_parameter/a",A)
	material.set("shader_parameter/b",B)
	material.set("shader_parameter/c",C)
	material.set("shader_parameter/d",D)
	material.set("shader_parameter/e",E)
	material.set("shader_parameter/Rq",Rq)
	material.set("shader_parameter/Gq",Gq)
	material.set("shader_parameter/Bq",Bq)
	
	$"../CanvasLayer/A Label".text = str(A)
	$"../CanvasLayer/B Label".text = str(B)
	$"../CanvasLayer/C Label".text = str(C)
	$"../CanvasLayer/D Label".text = str(D)
	$"../CanvasLayer/E Label".text = str(E)
	
	$"../CanvasLayer/f equation Label".text = str("f(z) = (" + str(A) + "z.x² - " + str(B) + "z.y² + " + str(C) + "x, " + str(D) + " * z.x * z.y + " + str(E) + "y)")
