extends Area2D

@export var speed = 400
# 1. Variable para conectar tu nodo Laser
@export var laser: Area2D 

var screen_size

func _ready():
	screen_size = get_viewport_rect().size

func _process(delta):
	
	var velocity = Vector2.ZERO
	var input_direction = Input.get_vector("Izquierda", "Derecha", "Arriba", "Abajo")
	
	if input_direction.length() > 0:
		velocity = input_direction * speed
	
	position += velocity * delta
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)
	
	if Input.is_action_just_pressed("Disparo"):
		if laser != null:

			laser.global_position = global_position
			print("¡Laser recargado en posición!")
		else:
			print("ERROR: No has asignado el nodo Laser en el Inspector")
