extends CharacterBody2D

var health=300
var enabled:bool=false
func _ready() -> void:
	$CollisionShape2D.disabled=false
	health=health*get_parent().get_parent().get_parent().get_parent().level
	if get_parent().get_parent().get_parent().get_parent().easy:
		health*=0.45




func _on_jump_delay_timeout() -> void:
	$AnimationPlayer.play("Jump")



func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name=="Jump":
		$JumpDelay.start()
		$AnimationPlayer.play("Idle")


func _process(_delta: float) -> void:
	if get_parent().get_parent().playerEntered and enabled==false:
		$JumpDelay.start()
		enabled=true
	isAlive()

func attack():
	var bullet = preload("res://time_bullet.tscn").instantiate()
	bullet.global_position=$BulletSpawnPosition.global_position
	get_parent().get_parent().add_child(bullet)
	for i in range(0,15):
		var bulletRotation=bullet.rotation_degrees
		bullet = preload("res://time_bullet.tscn").instantiate()
		bullet.global_position=$BulletSpawnPosition.global_position
		bullet.rotation_degrees=bulletRotation+22.5
		get_parent().get_parent().add_child(bullet)

func isAlive():
	if health<=0:
		$AnimationPlayer2.play("death")

func _on_hit_detection_area_entered(area: Area2D) -> void:
	if health>0:
		if area.name=="explosion":
			health-=area.get_parent().get_parent().get_parent().gunDamage
			$AnimationPlayer2.play("hit")
		elif not area.get_node_or_null("Sprite2D")==null:
			if area.get_node("Sprite2D").texture==preload("res://Sprites/Weapons/bullet.png"):
				health-=area.get_parent().get_parent().gunDamage
				$AnimationPlayer2.play("hit")
