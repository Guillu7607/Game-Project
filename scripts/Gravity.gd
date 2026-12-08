extends CharacterBody2D

@export var walk_speed: float = 500.0
@export var sprint_speed: float = 1000.0
@export var jump_velocity: float = -700.0
@export var wall_jump_velocity: float = -690.0
@export var fall_limit_y: float = 500.0
@export var max_falls: int = 3

@onready var sprite: Node2D = $jug
@onready var coyote_timer: Timer = $Coyote

var fall_counter: int = 0
var was_on_floor: bool = false
var coyote_available: bool = false



func _physics_process(delta: float) -> void:
	var on_floor := is_on_floor()

	# Activar coyote time justo al salir del suelo sin haber saltado
	if was_on_floor and not on_floor and velocity.y >= 0.0:
		coyote_available = true
		if coyote_timer:
			coyote_timer.start()
	elif on_floor:
		coyote_available = false
		if coyote_timer and not coyote_timer.is_stopped():
			coyote_timer.stop()

	# Gravedad
	if not on_floor:
		velocity += get_gravity() * delta

	# Movimiento horizontal (listo para añadir aceleración en el futuro)
	var move_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var direction := Input.get_axis("left", "right")
	velocity.x = direction * move_speed

	# Salto desde suelo o coyote time
	if Input.is_action_just_pressed("Jump"):
		if on_floor or (coyote_available and coyote_timer and not coyote_timer.is_stopped()):
			velocity.y = jump_velocity
			coyote_available = false
			if coyote_timer:
				coyote_timer.stop()
		elif is_on_wall():
			velocity.y = wall_jump_velocity

	# Límite de caída y cambio de escena
	if global_position.y > fall_limit_y:
		global_position = Vector2(1.0, 1.0)
		velocity = Vector2.ZERO
		fall_counter += 1
		if fall_counter >= max_falls:
			fall_counter = 0
			get_tree().change_scene_to_file("res://fin.tscn")

	move_and_slide()
	was_on_floor = is_on_floor()


func start_pound() -> void:
	pass


func end_pound() -> void:
	pass


func ground_pound() -> void:
	pass
