extends LineEdit
var sentenceplan = []
var sentencei = 0

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("enter"):
		enter()

func enter():
	editable = false
	var splentence = text.rsplit("/", true, 0)
	for i in splentence.size():
		var splord  = splentence[i].rsplit(".", true, 0)
		sentenceplan.append([])
		
		# noun plurality and definiteness
		if splord[1] == "NULL":
			sentenceplan[i].append(0)
		if splord[1] == "INDEF SG":
			sentenceplan[i].append(0.5)
		if splord[1] == "INDEF PL":
			sentenceplan[i].append(3)
		if splord[1] == "DEF SG" or splord[1] == "SG":
			sentenceplan[i].append(1)
		if splord[1] == "DEF PL" or splord[1] == "PL":
			sentenceplan[i].append(1.5)
		# verb position
		if splord[1] == "X? Y? Z? W-":
			sentenceplan[i].append(-2.1)
		if splord[1] == "X? Y? Z? W0":
			sentenceplan[i].append(-2)
		if splord[1] == "X? Y? Z? W+":
			sentenceplan[i].append(-1.9)
		if splord[1] == "X? Y? Z? Wa":
			sentenceplan[i].append(-1.8)
		if splord[1] == "X? Y? Z? W?":
			sentenceplan[i].append(-2.2)
		
		sentenceplan[i].append(1)
		sentenceplan[i].append(1)
		
		#----------------------------Nouns (+Pronouns)--------------------------
		# people and demographs class
		if splord[0] == "I":
			sentenceplan[i].append(-2)
			sentenceplan[i].append(-1)
		if splord[0] == "you":
			sentenceplan[i].append(-2)
			sentenceplan[i].append(-2)
		if splord[0] == "they":
			sentenceplan[i].append(-2)
			sentenceplan[i].append(-3)
		if splord[0] == "person":
			sentenceplan[i].append(-2)
			sentenceplan[i].append(1)
		# botany class
		if splord[0] == "fruit":
			sentenceplan[i].append(-2.05)
			sentenceplan[i].append(1)
		if splord[0] == "apple":
			sentenceplan[i].append(-2.05)
			sentenceplan[i].append(2)
		if splord[0] == "pear":
			sentenceplan[i].append(-2.05)
			sentenceplan[i].append(2.05)
		# math
		if splord[0] == "math":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(1)
		if splord[0] == "addition":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(1.1)
		if splord[0] == "subtraction":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(0.9)
		if splord[0] == "multiplication":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(2.2)
		if splord[0] == "division":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(0.45)
		if splord[0] == "fractal":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(3)
		if splord[0] == "mandelbrot set":
			sentenceplan[i].append(-2.71)
			sentenceplan[i].append(2.99)
		#--------------------------------Verbs----------------------------------
		# misc.
		if splord[0] == "be":
			sentenceplan[i].append(2)
			sentenceplan[i].append(1)
	
	print(sentenceplan)
	$Timer.start()

func _on_timer_timeout() -> void:
	if sentencei >= sentenceplan.size():
		sentencei = 0
	$"../A Slider".value = sentenceplan[sentencei][0]
	$"../B Slider".value = sentenceplan[sentencei][1]
	$"../C Slider".value = sentenceplan[sentencei][2]
	$"../D Slider".value = sentenceplan[sentencei][3]
	$"../E Slider".value = sentenceplan[sentencei][4]
	sentencei += 1
