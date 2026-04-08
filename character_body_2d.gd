extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	position.x = 400
	position.y = 324

func _physics_process(delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
	#	velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	var direccio = Input.get_vector("mou_esq","mou_dreta","mou_up","mou_down")
	velocity = direccio * SPEED
	
	move_and_slide()
