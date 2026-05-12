extends CharacterBody2D
var enabled:bool=false
var health = 100
const speed=200
var distance:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health=health*get_parent().get_parent().get_parent().get_parent().level
	if get_parent().get_parent().get_parent().get_parent().easy:
		health*=0.45

func _process(_delta: float) -> void:
	if get_parent().get_parent().playerEntered and enabled==false:
		$ShootingDelay.start()
		enabled=true
	var playerPos=get_parent().get_parent().get_parent().get_parent().get_node_or_null("Player")#xd
	if playerPos:
		if enabled and $NavigationAgent2D:
			$NavigationAgent2D.target_position=playerPos.global_position
		isAlive()
		$Sprite/Origin.look_at(playerPos.global_position)
		updateAnimation()

func updateAnimation():
	if absf(velocity.y)<30:
		$AnimationPlayer.play("Idle")
	elif velocity.y>0:
		$AnimationPlayer.play("down")
	elif $AnimationPlayer.current_animation!="up":
		$AnimationPlayer.play("up")

func isAlive():
	if health<=0:
		enabled=false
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


func _physics_process(delta: float) -> void:
	var playerPos=get_parent().get_parent().get_parent().get_parent().get_node_or_null("Player")#xd
	if playerPos:
		distance=global_position.distance_to(playerPos.global_position )
		if enabled and distance>150:
			var direction=$NavigationAgent2D.get_next_path_position()-global_position
			direction=direction.normalized()
			velocity=velocity.lerp(direction*speed,delta)
		
		else: 
			velocity=velocity.lerp(Vector2.ZERO,delta*5)
	move_and_slide()


func _on_shooting_delay_timeout() -> void:
	if distance<700:
		$Shoot.play()
		var bullet = preload("res://time_bullet.tscn").instantiate()	
		bullet.global_position=$Sprite/Origin/Weapon/bulletSpawn.global_position
		bullet.rotation_degrees=$Sprite/Origin.rotation_degrees
		get_parent().get_parent().add_child(bullet)
