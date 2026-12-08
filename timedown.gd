extends Area2D

@onready var timer: Timer = $Timer
@export var countdown_label: Label
@export var player_node: Node2D
@export var offset_jugador: Vector2 = Vector2(0, -40)

@export_file("*.tscn") var game_over_scene: String = "res://fin.tscn"
@export var solo_una_vez: bool = true

var ya_activado: bool = false

func _ready() -> void:
	if countdown_label:
		countdown_label.visible = false

func _on_body_entered(body: Node2D) -> void:
	print("Entró al Area2D: ", body.name, " | Grupos: ", body.get_groups())

	if solo_una_vez and ya_activado:
		return

	if body.name == "Player" or body.is_in_group("player"):
		ya_activado = true
		countdown_label.visible = true
		timer.start()
		_actualizar_label()
		print("Timer iniciado correctamente")

func _process(_delta: float) -> void:
	if not timer.is_stopped():
		_actualizar_label()
		if countdown_label and player_node:
			countdown_label.global_position = player_node.global_position + offset_jugador

func _actualizar_label() -> void:
	var segundos_restantes := int(ceil(timer.time_left))
	countdown_label.text = str(max(segundos_restantes, 0))

func _on_timer_timeout() -> void:
	countdown_label.text = "0"
	if game_over_scene != "":
		get_tree().change_scene_to_file(game_over_scene)
