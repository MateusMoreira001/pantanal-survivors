extends CharacterBody2D

## velocidade inicial da capivara
@export var speed: float = 110.0

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
		##a ordem importa em relação ao o grafico xy
	)
	
	velocity = direction * speed
	
	print(velocity.length())
	
	move_and_slide()
