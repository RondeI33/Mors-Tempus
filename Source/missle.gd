extends Area2D
const SPEED=1800
var player
var stop:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player=get_parent().get_parent()
	global_position=player.get_node("Origin/Weapon/BulletSpawnPoint").global_position
	$".".rotation=player.get_node("Origin").rotation
	scale=Vector2.ONE*player.damage
	$explosion/CollisionShape2D.disabled=true

func _physics_process(delta: float) -> void:
	if not stop:
		position += transform.x * SPEED * delta


func _on_area_entered(_area: Area2D) -> void:
	stop=true
	$AnimationPlayer.play("boom")


func _on_body_entered(_body: Node2D) -> void:
	stop=true
	$AnimationPlayer.play("boom")
