extends CharacterBody2D

const speed=225
var enabled:bool=false
var health=150
var distance:Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health=health*get_parent().get_parent().get_parent().get_parent().level
	if get_parent().get_parent().get_parent().get_parent().easy:
		health*=0.45
	$Sprite/Down.visible=false
	$Sprite/Up.visible=false
	$Sprite/Left.visible=false
	$Sprite/Right.visible=false


func _process(_delta: float) -> void:
	if get_parent().get_parent().playerEntered and enabled==false:
		enabled=true
	var playerPos=get_parent().get_parent().get_parent().get_parent().get_node_or_null("Player") #xd
	if enabled and $NavigationAgent2D and playerPos:
		$NavigationAgent2D.target_position=playerPos.global_position
	isAlive()
	updateAnimation()
	attack()
	
	
func attack():
	if enabled and (absf(distance.x)<550 or absf(distance.y)<550) and $AttackTimer.is_stopped() and $AttackTimer2.is_stopped():
		if distance.x>0 and distance.x<550 and distance.y>0 and distance.y<50:
			$Bird.play()
			$AnimationPlayer.play("AttackLeft")
			$AttackTimer.start()

		if distance.x<0 and distance.x>-550 and distance.y>0 and distance.y<50:
			$Bird.play()
			$AnimationPlayer.play("AttackRight")
			$AttackTimer.start()

		if distance.y<0 and distance.y>-550 and distance.x>0 and distance.x<50:
			$Bird.play()
			$AnimationPlayer.play("AttackDown")
			$AttackTimer.start()
		if distance.y<0 and distance.y>-550 and distance.x<0 and distance.x>-50:
			$Bird.play()
			$AnimationPlayer.play("AttackDown")
			$AttackTimer.start()
		if distance.y>0 and distance.y<550 and distance.x>0 and distance.x<50:
			$Bird.play()
			$AnimationPlayer.play("AttackUp")
			$AttackTimer.start()
		if distance.y>0 and distance.y<550 and distance.x<0 and distance.x>-50:
			$Bird.play()
			$AnimationPlayer.play("AttackUp")
			$AttackTimer.start()

func updateAnimation():
	if absf(velocity.y)<30 and absf(velocity.x)<30:
		$AnimationPlayer3.play("Idle")
	elif velocity.y>30:
		$AnimationPlayer3.play("down")
	elif velocity.y<-30:
		$AnimationPlayer3.play("up")
	elif velocity.x>30:
		$AnimationPlayer3.play("right")
	elif velocity.x<-30:
		$AnimationPlayer3.play("left")


func _physics_process(delta: float) -> void:
	var playerPos=get_parent().get_parent().get_parent().get_parent().get_node_or_null("Player")#xd
	if playerPos:
		distance.x=global_position.x-playerPos.global_position.x
		distance.y=global_position.y-playerPos.global_position.y
		if enabled and $AttackTimer.is_stopped():
			var direction=$NavigationAgent2D.get_next_path_position()-global_position
			direction=direction.normalized()
			velocity=velocity.lerp(direction*speed,delta)
		else: 
			velocity=velocity.lerp(Vector2.ZERO,delta*5)
	move_and_slide()

	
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


func _on_attack_timer_timeout() -> void:
	$AttackTimer2.start()


func _on_hit_detection_body_entered(body: Node2D) -> void:
	if body.name=="Player":
		body.takeDamage(10000)
