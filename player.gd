extends CharacterBody2D
var speed = 200
var gravity = 800
var jump_power = 1100

func _physics_process(delta):
	velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_power
		$AudioStreamPlayer2D.play()
	if Input.is_action_pressed("right"):
		position.x += speed * delta
		$Sprite2D.flip_h = true
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
		$Sprite2D.flip_h = false
	if not is_on_floor():
		velocity.y += 150 * delta
	move_and_slide()
