extends Area2D

var player:Node2D

var price:int
var priceM:int
func _ready() -> void:
	randomize()
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
	var rs=randi_range(0,4)
	if rs==0:
		if bool(randi_range(0,1)):
			if bool(randi_range(0,1)):
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Bag3.png")
			else:
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Bag2.png")
		else:
			$Sprite2D.texture=preload("res://Sprites/Upgrades/Bag1.png")
	if rs==1:
		if bool(randi_range(0,1)):
			if bool(randi_range(0,1)):
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Damage3.png")
			else:
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Damage2.png")
		else:
			$Sprite2D.texture=preload("res://Sprites/Upgrades/Damage1.png")
	if rs==2:
		if bool(randi_range(0,1)):
			if bool(randi_range(0,1)):
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Firerate3.png")
			else:
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Firerate2.png")
		else:
			$Sprite2D.texture=preload("res://Sprites/Upgrades/Firerate1.png")
	if rs==3:
		if bool(randi_range(0,1)):
			if bool(randi_range(0,1)):
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Mag3.png")
			else:
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Mag2.png")
		else:
			$Sprite2D.texture=preload("res://Sprites/Upgrades/Mag1.png")
	if rs==4:
		if bool(randi_range(0,1)):
			if bool(randi_range(0,1)):
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Time3.png")
			else:
				$Sprite2D.texture=preload("res://Sprites/Upgrades/Time2.png")
		else:
			$Sprite2D.texture=preload("res://Sprites/Upgrades/Time1.png")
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
			if player.get_node("Inventory").addItem($Sprite2D.texture):
				player.get_node("Buy").play()
				player.finalRemoveMoney(finalPrice)
				queue_free.call_deferred()

func _on_body_entered(body: Node2D) -> void:
	$Select.visible=true
	$Sprite2D.modulate=Color(1,1,1,1)
	player=body

func _on_body_exited(_body: Node2D) -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
