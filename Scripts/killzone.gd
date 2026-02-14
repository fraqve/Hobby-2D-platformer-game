extends Area2D

@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		timer.start()
		# slow mo for bettr death
		Engine.time_scale =  0.5
		body.die()


func _on_timer_timeout() -> void:
	# need to set back time to normal
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
