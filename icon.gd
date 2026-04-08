extends Sprite2D
var velocitat = 200
var direccio = Vector2(0,0)
var w = 15
var SS = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Replace with function body.
	position.x = 100
	position.y = 324

func _moviment() -> void:
	direccio = Vector2(0,0)
	
	if Input.is_action_pressed("mou_dreta"):
		direccio += Vector2.RIGHT
	if Input.is_action_pressed("mou_esq"):
		direccio += Vector2.LEFT
	if Input.is_action_pressed("mou_up"):
		direccio += Vector2.UP
	if Input.is_action_pressed("mou_down"):
		direccio += Vector2.DOWN
		
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _jump() -> void:
	SS = -5
	for i in range(0,10):
		position.y+=SS
		SS += 1
@onready var child: Sprite2D = $CHILD

func _process(delta: float) -> void:
	
	#_moviment()
	
	if Input.is_action_pressed("special"):
		velocitat += velocitat*0.1
		await(0.1)
	
	direccio = Input.get_vector("mou_esq","mou_dreta","mou_up","mou_down")
	if position.x > 1085:
		position.x = 1085
	if position.x < 65:
		position.x = 65
	
	if position.y > 580:
		position.y = 580
	if position.y < 65:
		position.y = 65
	
	position += direccio * velocitat * delta
	
	child.rotation += 2 * delta * direccio.dot(Vector2.RIGHT)
	
