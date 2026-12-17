extends CharacterBody2D

const VELOCIDAD = 250.0
const SALTO = -450.0
const GRAVEDAD = 900.0
const EMPUJE = 30.0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVEDAD * delta

	velocity.x = Input.get_axis("ui_left", "ui_right") * VELOCIDAD

	if (Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up")) and is_on_floor():
		velocity.y = SALTO

	move_and_slide()

	# Empujar las cajas (RigidBody2D)
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		var objeto = c.get_collider()
		if objeto is RigidBody2D:
			objeto.apply_central_impulse(-c.get_normal() * EMPUJE)
