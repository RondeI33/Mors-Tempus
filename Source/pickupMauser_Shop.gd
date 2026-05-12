extends Area2D

var player:Node2D

var price:int
var priceM:int
func _ready() -> void:
	randomize()
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
	var randPrice=randi_range(5,15)
	price=randPrice*60
	while price>59:
		price-=60
		priceM+=1
	randPrice=randi_range(0,59)
	price=randPrice
	$MoneyText.text="[font=res://Sprites/UI/chunky.ttf][font_size=24][color=#22FF22][bgcolor=#00000077]"+str(priceM).pad_zeros(2)+":"+str(price).pad_zeros(2)+"$"
	
func _process(_delta: float) -> void:
	if $Select.visible and Input.is_action_just_pressed("Buy") and not $Sprite2D.texture==null:
		var finalPrice=price+(priceM*60)
		if player.removeMoney(finalPrice):
			player.get_node("Buy").play()
			player.finalRemoveMoney(finalPrice)
			player.definitiveSwitchWeapon()
			player.get_node("UI/WeaponSlot2/Weapon").texture=preload("res://Sprites/Weapons/mauser.png")
			player.get_node("WeaponDelay").wait_time=0.7*player.fireRate
			player.get_node("UI/RichTextLabel").position=Vector2(514,44)
			player.gunDamage=10*player.damage
			player.maxAmmo=ceil(16*player.magazine)
			player.ammo=ceil(16*player.magazine)
			player.updateWeapon()
			queue_free.call_deferred()

func _on_body_entered(body: Node2D) -> void:
	$Select.visible=true
	$Sprite2D.modulate=Color(1,1,1,1)
	player=body

func _on_body_exited(_body: Node2D) -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
