extends CanvasLayer
@onready var label: Label = $Control/HBoxContainer/Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameEvent.collected_coin.connect(_on_collected_coin)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_collected_coin(new_amount):
	label.text = str(new_amount)
