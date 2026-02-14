extends AnimatedSprite2D
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_down: RayCast2D = $RayCastDown
@onready var slime: AnimatedSprite2D = $"."


@export var SPEED = 50
var direction = 1
var ray_offset_down = 7
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# if slime htis wall this handles its direction
	if ray_cast_right.is_colliding():
		direction = -1
		slime.flip_h = (direction == -1)
	if ray_cast_left.is_colliding():
		direction = 1
		slime.flip_h = (direction == -1)
	
	if not ray_cast_down.is_colliding():
		direction *= -1 # Flip direction (1 becomes -1, -1 becomes 1)
		slime.flip_h = (direction == -1) # Flips the sprite only when moving left (-1)
		
	ray_cast_down.position.x = ray_offset_down * direction
	position.x += SPEED * direction * delta
	
	
