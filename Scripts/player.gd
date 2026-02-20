extends CharacterBody2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var jump: AudioStreamPlayer2D = $SFX/Jump

@export var gravity_scale: float = 0.8  # Lower than 1.0 makes it floatier
@export var SPEED = 90
@export var JUMP_VELOCITY = -300.0

var cur_gravity = 980
var is_dead = false
var coin_score = 0





# note to self when using velcotiy and postion do no not use only = if im doing movment
# else im just gonna question mylife chcoies (it  teleportes not moves)
# position.x = 50   # "Go TO 50" (Teleport)
# position.x += 50  # "Go 50 steps FORWARD from where you are" (Movement)

# Bounce of ennemies 
func bounce():
	velocity.y = -250
	move_and_slide()
# Handles death
func die():
	is_dead = true
	velocity = Vector2.ZERO
	collision_shape_2d.queue_free()
	velocity.y = -180

func get_coin():
	coin_score += 1
	GameEvent.collected_coin.emit(coin_score)
	
func dash(direction):
	if is_on_floor():
		pass
	velocity.x += 200 * direction
	



func _physics_process(delta: float) -> void:
	# Handles the death makes player cant move
	if is_dead:
		velocity.y += cur_gravity * delta
		animated_sprite_2d.play("Idle")
		animated_sprite_2d.stop()
		move_and_slide()
		return

	
	# Gravity
	if not is_on_floor():
		if velocity.y < 0:
			velocity.y += cur_gravity * gravity_scale * delta
			animated_sprite_2d.play("Jump")
		else:
			velocity.y += cur_gravity * 1.2 * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()

	# Get the input direction 
	var direction := Input.get_axis("ui_left", "ui_right")
	
	# and handle the movement/deceleration.
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# flips sprite acording to direction
	if direction == 1:
		animated_sprite_2d.flip_h = false
		
	elif direction == -1:
		animated_sprite_2d.flip_h = true

	# handling the aniations
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("Idle")
		else:
			animated_sprite_2d.play("Run")
	else:
		animated_sprite_2d.play("Jump")
		

	move_and_slide()
