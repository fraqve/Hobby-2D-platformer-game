extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var gravity_scale: float = 0.8  # Lower than 1.0 makes it floatier
@export var SPEED = 90
@export var JUMP_VELOCITY = -300.0
var cur_gravity = 980
func bounce():
	velocity.y = -250
	move_and_slide()

func die():
	velocity = Vector2.ZERO
	animated_sprite_2d.hide()
	set_physics_process(false)
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		if velocity.y < 0:
			velocity.y += cur_gravity * gravity_scale * delta
		else:
			velocity.y += cur_gravity * 1.2 * delta
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction == -1:
		animated_sprite_2d.flip_h = true

	move_and_slide()
