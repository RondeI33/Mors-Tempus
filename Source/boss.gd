extends CharacterBody2D
var health=4000
var enabled:bool=false

func _ready() -> void:
	if get_parent().get_parent().get_parent().get_parent().easy:
		health*=0.45
	$TextureProgressBar.max_value=health
	$TextureProgressBar.value=health

func _process(_delta: float) -> void:
	if get_parent().get_parent().playerEntered and enabled==false:
		enabled=true
		$attackDelay.start()
	isAlive()

var bulletRotation=0
var bulletsShot=0
func attack():
	var ra=randi_range(1,3)
	if ra==1:
		bulletsShot=60
		bulletRotation=0
		$shootBullets.start()
	elif ra==2:
		$AnimationPlayer4.play("DangerUp")
	elif ra==3:
		$AnimationPlayer4.play("DangerRight")

func spawnBullet():
	$Shoot.play()
	var bullet = preload("res://time_bullet.tscn").instantiate()
	bullet.global_position=$BulletSpawnPosition.global_position
	bullet.rotation_degrees=bulletRotation
	get_parent().get_parent().add_child(bullet)



func isAlive():
	if health<=0:
		$AnimationPlayer2.play("death")

func _on_hit_detection_area_entered(area: Area2D) -> void:
	if health>0:
		if area.name=="explosion":
			health-=area.get_parent().get_parent().get_parent().gunDamage
			$TextureProgressBar.value=health
			$AnimationPlayer2.play("hit")
		elif not area.get_node_or_null("Sprite2D")==null:
			if area.get_node("Sprite2D").texture==preload("res://Sprites/Weapons/bullet.png"):
				health-=area.get_parent().get_parent().gunDamage
				$TextureProgressBar.value=health
				$AnimationPlayer2.play("hit")
				
func _on_spike_body_entered(body: Node2D) -> void:
	if body.name=="Player":
		body.takeDamage(30000)


func _on_shoot_bullets_timeout() -> void:
	bulletRotation+=22.5
	bulletsShot-=1
	spawnBullet()
	if bulletsShot>0:
		$shootBullets.start()
	else:
		$shootBullets.stop()
		$attackDelay.start()

func _on_attack_delay_timeout() -> void:
	attack()
