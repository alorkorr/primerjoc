extends Area2D

var velocitat = randf_range(-45,-85)
var randomX = randf_range(1000,1500)
var randomY = randf_range(50,598)
var acc = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = randomX
	position.y = randomY
	visible = true

@onready var meteor: Sprite2D = $meteorit

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += velocitat * delta
	
func _on_body_entered(body) -> void:
	rotation += 30
	visible = false
	meteor.explosio.visible = true
	await get_tree().create_timer(1.0).timeout
	meteor.explosio.visible = false


func _on_timer_timeout() -> void:
	pass # Replace with function body.
