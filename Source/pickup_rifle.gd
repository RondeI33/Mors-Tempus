extends Area2D

var player:Node2D

func _ready() -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)

func _process(_delta: float) -> void:
	if $Select.visible and Input.is_action_just_pressed("pickup"):
		player.definitiveSwitchWeapon()
		player.get_node("UI/WeaponSlot2/Weapon").texture=preload("res://Sprites/Weapons/rifle.png")
		player.get_node("UI/RichTextLabel").position=Vector2(514,44)
		player.get_node("WeaponDelay").wait_time=0.1*player.fireRate
		player.gunDamage=7*player.damage
		player.maxAmmo=ceil(30*player.magazine)
		player.ammo=ceil(30*player.magazine)
		player.updateWeapon()
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	$Select.visible=true
	$Sprite2D.modulate=Color(1,1,1,1)
	player=body

func _on_body_exited(_body: Node2D) -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
