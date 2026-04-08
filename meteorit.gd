extends Sprite2D
@onready var explosion: Sprite2D = $explosio

func HIT():
	visible = false
	await get_tree().create_timer(1.0).timeout
	visible = true
	explosion.explosio()
	visible = false
