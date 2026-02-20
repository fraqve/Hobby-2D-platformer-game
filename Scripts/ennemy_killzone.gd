extends Area2D



# Called when the node enters the scene tree for the first time.

@onready var ennemy = get_parent()


# Called every frame. 'delta' is the elapsed time since the previous frame.




func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if body.velocity.y > 0:
			body.bounce()
			ennemy.set_process(false)
			ennemy.get_node("AnimationPlayer").play("Death")
