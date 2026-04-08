extends Label
var segons = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str(segons)

func _on_timer_timeout() -> void:
	segons +=1
	text = str(segons)
