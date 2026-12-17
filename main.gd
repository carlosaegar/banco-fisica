extends Node2D

@onready var jugador = $Jugador
@onready var caja = $Caja
@onready var bola = $Pendulo/Bola
@onready var anclaje = $Pendulo/Anclaje
@onready var cuerda = $Pendulo/Cuerda
@onready var etiqueta = $Etiqueta

var inicio_jugador: Vector2

func _ready():
	inicio_jugador = jugador.position
	$Meta.body_entered.connect(_on_meta_body_entered)

func _process(_delta):
	# La cuerda sigue a la bola
	cuerda.points = PackedVector2Array([
	cuerda.to_local(anclaje.global_position),
	cuerda.to_local(bola.global_position)
])
	# Si la bola toca al jugador, vuelve al inicio
	if _rect(bola).intersects(_rect(jugador)):
		jugador.position = inicio_jugador
		jugador.velocity = Vector2.ZERO

	if Input.is_key_pressed(KEY_R):
		get_tree().reload_current_scene()

func _on_meta_body_entered(cuerpo):
	if cuerpo == caja:
		etiqueta.text = "¡Has llevado la caja a la meta! (R para reiniciar)"

# Rectángulo de un nodo según el tamaño de su Forma
func _rect(nodo) -> Rect2:
	var tam = nodo.get_node("Forma").shape.size
	return Rect2(nodo.global_position - tam / 2, tam)
