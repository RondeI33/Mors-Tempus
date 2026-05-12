extends CharacterBody2D

var speed=400
const acceleration=12000
var friction=3000
var input=Vector2.ZERO
var canDash:bool=true
var fireRate=1
var damage=1
var magazine=1
var time=1
var ammo=6
var maxAmmo=6
var gunDamage=25
var colorCount=0
var ms:int=0
var s:int=0
var m:int=0
var money:int=0
var moneyS:int=0
var moneyM:int=0
var enemyCount:int = 0
var canMove:bool=true
var youDidIT:bool=false
var playMoneyOnce:bool=false
func _ready() -> void:
	Engine.time_scale=1
	$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]6"
	$UI/RichTextLabel3.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]6"
	$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=true
	$GPUParticles2D.emitting=false
	$Shadow.visible=true
	$Sprite.visible=true
	$Camera2D.enabled=true
	load_()
	if youDidIT:
		$Congratulations.visible=youDidIT
		$Congratulations.position=Vector2(1,-50)
func _process(delta: float) -> void:
	if not is_queued_for_deletion():
		$Origin.look_at(get_global_mouse_position())
		weaponSwitch()
		fire()
		if enemyCount>0:
			clock(delta)
			deathCheck()
			if playMoneyOnce:
				playMoneyOnce=false
		elif ms>0 or m>0 or s>0:
			if not playMoneyOnce:
				$Money.play()
				playMoneyOnce=true
			addMoney(delta)
		bodyClock()

func setTopLevel(pos:Vector2):
	$UI.global_position=pos
	$Inventory.global_position=pos+Vector2(560,290)
	$Camera2D.global_position=pos+Vector2(960,540)
	$TextureRect.global_position=pos+Vector2(0,128)


func createMenu():
	get_parent().createMenu()

func save():
	youDidIT=true
	var config_file := ConfigFile.new()
	var error := config_file.save("res://outcome.ini")
	if error:
		return
	config_file.set_value("you", "outcome", true)

func load_():
	var config_file := ConfigFile.new()
	var error := config_file.load("res://outcome.ini")

	if error:
		youDidIT=false
	else:
		youDidIT=config_file.get_value("you", "outcome", 1)

func addMoney(delta):
	var tempTime=ms+s*1000+m*60000
	var moneyAdded=max(tempTime*3,6666)*delta
	tempTime-=moneyAdded
	if tempTime<0:
		tempTime=0
	var temps=0
	var tempm=0
	while tempTime>999:
		tempTime-=1000
		temps+=1
	while temps>59:
		temps-=60
		tempm+=1
	ms=tempTime
	m=tempm
	s=temps
	if tempTime>0:
		$UI/ClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=60][color=#22FF22]"+str(m).pad_zeros(2)+":"+str(s).pad_zeros(2)+":"+str(ms).pad_zeros(3)
	else:
		$UI/ClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=60]00:00:000"
	money+=moneyAdded
	while money>999:
		money-=1000
		moneyS+=1
	while moneyS>59:
		moneyS-=60
		moneyM+=1
	$UI/MoneyText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=60][color=#22FF22]"+str(moneyM).pad_zeros(2)+":"+str(moneyS).pad_zeros(2)+"$"

func stopMusic():
	get_parent().get_node("Level2Music").stop()
	get_parent().get_node("Level1Music").stop()
	get_parent().get_node("Level3Music").stop()

func removeMoney(mon)->bool:
	money=moneyS*1000+(moneyM*60000)+money
	if money>=mon*1000:
		moneyS=0
		moneyM=0
		return true
	else:
		money=money-(moneyS*1000)-(moneyM*60000)
		$AnimationPlayer9.play("notEnoughMoney")
		return false

func finalRemoveMoney(mon):
	money-=mon*1000
	while money>999:
		money-=1000
		moneyS+=1
	while moneyS>59:
		moneyS-=60
		moneyM+=1
	$UI/MoneyText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=60][color=#22FF22]"+str(moneyM).pad_zeros(2)+":"+str(moneyS).pad_zeros(2)+"$"

func bodyClock():
	if m>=9:
		$Numbers/minute.frame=9
	else:
		$Numbers/minute.frame=m
	$Numbers/second1.frame=int(fmod(s,10))
	$Numbers/second2.frame=int(float(s)/10)
	if m==0 and s<10 and enemyCount>0:
		$Numbers2/second1.frame=int(fmod(s,10))
		$Numbers2/second2.frame=int(float(s)/10)
		if not $Numbers2.visible:
			$Clock.play()
			$Numbers2.visible=true
			$Numbers2.scale=5*Vector2.ONE
			
	else:
		if $Numbers2.visible:
			$Clock.stop()
			$Numbers2.visible=false
		
func resetClock():
	$Numbers.visible=true
	ms=int(60000*time)
	if get_parent().easy:
		ms*=3

func updateWeaponStats():
	
	definitiveSwitchWeapon()
	if $Origin/Weapon.texture==preload("res://Sprites/Weapons/rifle.png"):
		$WeaponDelay.wait_time=0.1*fireRate
		gunDamage=7*damage
		maxAmmo=ceil(30*magazine)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/revolver.png") :
		$WeaponDelay.wait_time=0.5*fireRate
		gunDamage=25*damage
		maxAmmo=ceil(6*magazine)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/mauser.png"):
		$WeaponDelay.wait_time=0.7*fireRate
		gunDamage=10*damage
		maxAmmo=ceil(16*magazine)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/shotgun.png"):
		$WeaponDelay.wait_time=1.2*fireRate
		gunDamage=35*damage
		maxAmmo=ceil(2*magazine)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/rpg.png"):
		$WeaponDelay.wait_time=1.2*fireRate
		gunDamage=150*damage
		maxAmmo=ceil(1*magazine)
	$UI/RichTextLabel3.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(maxAmmo)
	

func _physics_process(delta):
	if not is_queued_for_deletion() and canMove:
		input = Input.get_vector("left","right","up","down")
		movement(delta)
		animation()
		move_and_slide()


func deathCheck():
	if ms==0 and s==0 and m==0 and ms_add==0 and m_add==0 and s_add==0:
		$AnimationPlayer7.queue("death")

func clock(delta: float):
	ms-=int(delta*1000/Engine.time_scale)
	while ms<0:
		if s<=0:
			if m<=0:
				ms=0
				break
			s+=60
			m-=1
		s-=1
		ms+=999
	while s<0:
		if m<=0:
				break
		m-=1
		s+=59
	if m<0:
		m=0
	while ms>999:
		ms-=1000
		s+=1
	while s>59:
		s-=60
		m+=1
	$UI/ClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=60]"+str(m).pad_zeros(2)+":"+str(s).pad_zeros(2)+":"+str(ms).pad_zeros(3)

func movement(delta):
	if canDash and Input.is_action_just_pressed("dash"):
		canDash=false
		speed=1600
		$Dash.play()
		$dashDuration.start()
		
	if input: velocity = velocity.move_toward(input * speed , delta * acceleration)
	else: velocity = velocity.move_toward(Vector2(0,0), delta * friction)

func animation():
	if input==Vector2.ZERO:
		if not $AnimationPlayer.current_animation == "Idle":
			$AnimationPlayer.play("Idle")
	elif input.y<=1.0 and input.y>0:
		$AnimationPlayer.play("Down")
	elif input.y>=-1.0 and input.y<0:
		$AnimationPlayer.play("Up")
	elif input.x==1.0:
		$AnimationPlayer.play("Right")
	elif input.x==-1.0:
		$AnimationPlayer.play("Left")

func weaponSwitch()->void:
	if Input.is_action_just_pressed("sword") and $Origin/Weapon.texture==$UI/WeaponSlot2/Weapon.texture:
		$Switch.play()
		$Origin/Weapon.texture=$UI/WeaponSlot1/Sword.texture
	if Input.is_action_just_pressed("weapon") and $Origin/Weapon.texture==$UI/WeaponSlot1/Sword.texture:
		$Switch.play()
		$Origin/Weapon.texture=$UI/WeaponSlot2/Weapon.texture
		if round($Origin/Weapon.rotation_degrees)==-45:
			$Origin/Weapon.rotation_degrees=45
			$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=true
			
func definitiveSwitchSword():
	if $Origin/Weapon.texture==$UI/WeaponSlot2/Weapon.texture:
		$Switch.play()
		$Origin/Weapon.texture=$UI/WeaponSlot1/Sword.texture

func definitiveSwitchWeapon():
	if $Origin/Weapon.texture==$UI/WeaponSlot1/Sword.texture:
		$Origin/Weapon.texture=$UI/WeaponSlot2/Weapon.texture
		$Switch.play()
		if round($Origin/Weapon.rotation_degrees)==-45:
			$Origin/Weapon.rotation_degrees=45
			$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=true

func fire()-> void:
	
	if $Origin/Weapon.texture==preload("res://Sprites/Weapons/sabre.png"):
		sword()
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/revolver.png") or $Origin/Weapon.texture==preload("res://Sprites/Weapons/rifle.png"):
		revolver()
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/mauser.png"):
		mauser()
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/shotgun.png"):
		shotgun()
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/rpg.png"):
		rpg()
	if Input.is_action_just_pressed("reload") and ammo<maxAmmo:
		ammo=0
		$AnimationPlayer2.play("reload")

func sword():
	if Input.is_action_just_pressed("shoot") and round($Origin/Weapon.rotation_degrees)==45:
		$Block.play()
		$Origin/Weapon.rotation_degrees=-45
		$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=false
	if Input.is_action_just_released("shoot") and round($Origin/Weapon.rotation_degrees)==-45:
		$Origin/Weapon.rotation_degrees=45
		$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=true

func revolver():
	if Input.is_action_pressed("shoot") and $WeaponDelay.is_stopped() and $UI.mouseInGame and not $Inventory.entered and ammo>0:
		var bullet = preload("res://bullet.tscn").instantiate()	
		$Bullets.add_child(bullet)
		$WeaponDelay.start()
		ammo-=1
		$AnimationPlayer4.play("tilt_gun")
		$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)
		if ammo==0:
			reload()

func mauser():
	if Input.is_action_pressed("shoot") and $WeaponDelay.is_stopped() and not $Inventory.entered and $UI.mouseInGame and ammo>0:
		$AnimationPlayer3.play("shoot")
		$WeaponDelay.start()

func shootBullet():
	if ammo>0:
		var bullet = preload("res://bullet.tscn").instantiate()	
		$Bullets.add_child(bullet)
		ammo-=1
		$AnimationPlayer4.play("tilt_gun")
		$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)
		if ammo==0:
			reload()
	
func shotgun():
	if Input.is_action_pressed("shoot") and $WeaponDelay.is_stopped() and not $Inventory.entered and $UI.mouseInGame and ammo>0:
		var bullet = preload("res://bullet.tscn").instantiate()	
		$Bullets.add_child(bullet)
		bullet = preload("res://bullet.tscn").instantiate()	
		$Origin.rotation_degrees-=8
		$Bullets.add_child(bullet)
		bullet = preload("res://bullet.tscn").instantiate()	
		$Origin.rotation_degrees-=8
		$Bullets.add_child(bullet)
		bullet = preload("res://bullet.tscn").instantiate()	
		$Origin.rotation_degrees+=24
		$Bullets.add_child(bullet)
		bullet = preload("res://bullet.tscn").instantiate()	
		$Origin.rotation_degrees+=8
		$Bullets.add_child(bullet)
		$Origin.rotation_degrees-=16
		$WeaponDelay.start()
		ammo-=1
		$AnimationPlayer4.play("tilt_gun")
		$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)
		if ammo==0:
			reload()

func rpg():
	if Input.is_action_pressed("shoot") and $WeaponDelay.is_stopped() and not $Inventory.entered and $UI.mouseInGame and ammo>0:
		var bullet = preload("res://missle.tscn").instantiate()	
		$Bullets.add_child(bullet)
		$WeaponDelay.start()
		ammo-=1
		$AnimationPlayer4.play("tilt_gun")
		$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)
		if ammo==0:
			reload()
		

func updateWeapon():
	if $Origin/Weapon.texture==preload("res://Sprites/Weapons/revolver.png"):
		var gun=preload("res://pickup_revolver.tscn").instantiate()
		gun.position=global_position
		get_parent().add_child(gun)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/mauser.png"):
		var gun=preload("res://pickup_mauser.tscn").instantiate()
		gun.position=global_position
		get_parent().add_child(gun)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/rifle.png"):
		var gun=preload("res://pickup_rifle.tscn").instantiate()
		gun.position=global_position
		get_parent().add_child(gun)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/shotgun.png"):
		var gun=preload("res://pickup_shotgun.tscn").instantiate()
		gun.position=global_position
		get_parent().add_child(gun)
	elif $Origin/Weapon.texture==preload("res://Sprites/Weapons/rpg.png"):
		var gun=preload("res://pickup_rpg.tscn").instantiate()
		gun.position=global_position
		get_parent().add_child(gun)
	$Origin/Weapon.texture=$UI/WeaponSlot2/Weapon.texture
	if round($Origin/Weapon.rotation_degrees)==-45:
			$Origin/Weapon.rotation_degrees=45
			$Origin/Weapon/SwordHitDetection/CollisionShape2D.disabled=true
	$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)
	$UI/RichTextLabel3.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(maxAmmo)
	
func reload()->void:
	$AnimationPlayer2.play("reload")

func _on_dash_duration_timeout() -> void:
	speed=400
	$dashCooldown.start()


func _on_dash_cooldown_timeout() -> void:
	canDash=true


func _on_animation_player_2_animation_finished(anim_name: StringName) -> void:
	if anim_name=="reload":
		ammo=maxAmmo
	$UI/RichTextLabel.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]"+str(ammo)


func ghosting():
	
	var sprite_2d: Sprite2D = $Sprite.duplicate()
	var animation_time = 0.066
	var fade_steps = 13
	var fade_amount = 0.9
	sprite_2d.modulate.a -= 0.9
	sprite_2d.top_level=true
	sprite_2d.scale=Vector2(0.65,0.65)
	sprite_2d.z_index=2
	if colorCount==1:
		sprite_2d.modulate=Color(0.5216, 0.502, 0.0, 1.0)
	elif colorCount==2:
		sprite_2d.modulate=Color(0.749, 0.7255, 0.0, 1.0)
	elif colorCount==3:
		sprite_2d.modulate=Color(1.0, 0.9686, 0.2, 1.0)
	elif colorCount==4:
		sprite_2d.modulate=Color(0.3294, 0.6157, 1.0, 1.0)
	elif colorCount==5:
		sprite_2d.modulate=Color(0.0, 0.4392, 0.8941, 1.0)
	elif colorCount==6:
		sprite_2d.modulate=Color(0.0, 0.2745, 0.5804, 1.0)
	add_child(sprite_2d)
	sprite_2d.global_position = global_position

	for i in range(fade_steps):
		await get_tree().create_timer((animation_time)).timeout
		if sprite_2d.modulate.a>0:
			sprite_2d.modulate.a -= fade_amount
	
	sprite_2d.queue_free()
var ms_add:int=0
var s_add:int=0
var m_add:int=0
var savedTime:int=0
func takeDamage(n:int):
	if $invTimer.is_stopped():
		ms_add=n
		savedTime-=n
		while ms_add>999:
			ms_add-=1000
			s_add+=1
		while s_add>59:
			s_add-=60
			m_add+=1
		$invTimer.start()
		$AnimationPlayer5.play("frames")
		updateExtraClock()

func updateExtraClock():
	if(savedTime<0):
		$RichTextLabel2.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#FF6666][outline_size=4]"+str(float(savedTime)/1000)+"s"
		$AnimationPlayer6.play("deal")
		$UI/AddingClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40][color=#FF0000]-"+str(m_add).pad_zeros(2)+":"+str(s_add).pad_zeros(2)+":"+str(ms_add).pad_zeros(3)
		$UI/AnimationPlayer3.play("deal")
	else:
		$RichTextLabel2.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#66FF66][outline_size=4]+"+str(float(savedTime)/1000)+"s"
		$AnimationPlayer6.play("deal")
		$UI/AddingClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]+"+str(m_add).pad_zeros(2)+":"+str(s_add).pad_zeros(2)+":"+str(ms_add).pad_zeros(3)
		$UI/AnimationPlayer3.play("add")

func addDamage(n:int):
	savedTime+=n
	ms_add=n
	while ms_add>999:
		ms_add-=1000
		s_add+=1
	while s_add>59:
		s_add-=60
		m_add+=1
	updateExtraClock()

func resetAddingClock():
	ms+=savedTime
	while ms>999:
		ms-=1000
		s+=1
	while s>59:
		s-=60
		m+=1
	ms_add=0
	s_add=0
	m_add=0
	savedTime=0
	$UI/AddingClockText.text="[font=res://Sprites/UI/Atomic.ttf][font_size=40]00:00:000"

func _on_ghosting_timer_timeout() -> void:
	if speed>400:
		colorCount+=1;
		if colorCount>6:
			colorCount=1
		ghosting()
