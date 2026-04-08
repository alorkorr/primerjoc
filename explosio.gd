extends Sprite2D

func explosio():
	visible = true
	await get_tree().create_timer(1.0).timeout
	visible = false
