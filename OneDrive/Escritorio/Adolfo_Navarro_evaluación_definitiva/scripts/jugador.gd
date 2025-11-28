extends CharacterBody2D

const SPEED = 180.0
const JUMP_VELOCITY = -280.0
const DASH = SPEED * 3

var jump_count = 0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jump_count = 0
	
	# Handle jump.
	if Input.is_action_just_pressed("SALTO") and jump_count < 2:
		velocity.y = JUMP_VELOCITY
		jump_count += 1
		$AnimatedSprite2D.play("JUMP")
		# Proximamente sonido de salto :D
		# $JumpSound.play()
	
	# Get the input direction
	var direction := Input.get_axis("IZQUIERDA", "DERECHA")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Manejar animaciones 
	if is_on_floor():
		if direction != 0:
			$AnimatedSprite2D.play("RUN")
		else:
			$AnimatedSprite2D.play("IDLE")
	else:
		if velocity.y < 0:
			$AnimatedSprite2D.play("JUMP")
		else:
			$AnimatedSprite2D.play("FALL")
	
	# Flip sprite según su dirección
	if direction == -1:
		$AnimatedSprite2D.flip_h = true

	elif direction == 1:
		$AnimatedSprite2D.flip_h = false
	
	move_and_slide()
	
	# Colisiones con RigidBody2D
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider() is RigidBody2D:
			collision.get_collider().apply_central_impulse(collision.get_normal() * -10)
