extends StaticBody2D

var velocitat = randf_range(-45,-85)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = 1500
	position.y = 300


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += velocitat * delta
