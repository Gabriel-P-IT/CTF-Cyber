extends CharacterBody2D

@export var speed = 400
var default_speed = 400

func _physics_process(delta): 
	var input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("move_right"):
		input_vector.x += 1
	if Input.is_action_pressed("move_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("move_down"):
		input_vector.y += 1
	if Input.is_action_pressed("move_up"):
		input_vector.y -= 1
		
	var current_speed = speed
	if Input.is_action_pressed("sprint"):
		current_speed = 800
	else:
		current_speed = default_speed

	if input_vector.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_h = input_vector.x < 0
	elif input_vector.y != 0:
		if input_vector.y > 0:
			$AnimatedSprite2D.animation = "back"
		else:
			$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_h = false

	if input_vector.length() > 0:
		input_vector = input_vector.normalized() * current_speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.animation = "idle"
		$AnimatedSprite2D.stop()

	velocity = input_vector
	move_and_slide()
