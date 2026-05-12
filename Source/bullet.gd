extends Node2D
const SPEED=1200
var player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player=get_parent().get_parent()
	global_position=player.get_node("Origin/Weapon/BulletSpawnPoint").global_position
	$".".rotation=player.get_node("Origin").rotation
	scale=Vector2.ONE*player.damage

func _physics_process(delta: float) -> void:
	position += transform.x * SPEED * delta


func _on_area_entered(_area: Area2D) -> void:
	queue_free()


func _on_body_entered(_body: Node2D) -> void:
	queue_free()
