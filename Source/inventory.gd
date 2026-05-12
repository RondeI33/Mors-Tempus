extends Area2D
var entered:bool
var slots:int =0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible=false
	$CollisionShape2D.disabled=true
	entered=false
	createSlots(2)
	if get_parent().get_parent().easy:
		$Inventory/ColorRect4/RichTextLabel.text="[font=res://Sprites/UI/chunky.ttf][font_size=24][color=#BBBBBB][outline_size=12][outline_color=#000000]DAMAGE=1\nFIRE RATE=1\nMAG SIZE=1\nTIME=03:00:00"
	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Inventory")||(Input.is_action_just_pressed("Pause") and visible):
		if visible:
			visible=false
			$CollisionShape2D.disabled=true
			entered=false
		elif not visible:
			visible=true
			$CollisionShape2D.disabled=false


func fitInSlot(path:Texture2D,pos:Vector2):
	if path:
		get_parent().get_node("Drop").play()
		var a:Array=$Slots.get_children()
		for i in a:
			if pos.x-i.global_position.x<=64 and pos.x-i.global_position.x>0 and pos.y-i.global_position.y<=64 and pos.y-i.global_position.y>0 and i.get_node("Item").texture==null:
				i.get_node("Item").texture=path
				i.get_node("Item").global_position=i.global_position+Vector2(32,32)
				return
		var item=preload("res://pickup.tscn").instantiate()
		item.get_node("Sprite2D").texture=path
		item.global_position=get_parent().global_position
		get_parent().get_parent().add_child(item)

func addItem(path:Texture2D)->bool:
	var a:Array=$Slots.get_children()
	for i in a:
		if i.get_node("Item").texture==null:
			i.get_node("Item").texture=path
			updateStats()
			return true
	get_parent().get_node("InventoryFull").play("full")
	return false
func createSlots(newSlots:int):
	
	if slots+newSlots>35:
		newSlots=35-slots
	for i in range(0,newSlots):
		var y:int=0
		var x=i+slots
		while x>4:
			y+=1
			x-=5
		var slot = preload("res://slot.tscn").instantiate()	
		slot.global_position=$Inventory/ColorRect.position+Vector2(x*64,y*64)
		$Slots.add_child(slot)
	slots=$Slots.get_child_count()


func updateStats():
	var dmg=1
	var fr=1
	var time=1
	var mag=1
	var a:Array=$Slots.get_children()
	var ms_add:int=0
	var s_add:int=0
	var m_add:int=0
	var tempSlots:int=0
	
	for i in a:
		if i.get_node("Item").texture==preload("res://Sprites/Upgrades/Damage1.png"):
			dmg+=0.1
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Damage2.png"):
			dmg+=0.3
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Damage3.png"):
			dmg+=0.5
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Mag1.png"):
			mag+=0.25
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Mag2.png"):
			mag+=0.5
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Mag3.png"):
			mag+=1
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Firerate1.png"):
			fr*=0.9
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Firerate2.png"):
			fr*=0.8
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Firerate3.png"):
			fr*=0.7
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Time1.png"):
			time+=0.25
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Time2.png"):
			time+=0.5
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Time3.png"):
			time+=1
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Bag1.png"):
			tempSlots+=2
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Bag2.png"):
			tempSlots+=4
		elif i.get_node("Item").texture==preload("res://Sprites/Upgrades/Bag3.png"):
			tempSlots+=6
	if get_parent().get_parent().easy:
		ms_add=time*180000
	else:
		ms_add=time*60000
	while ms_add>999:
		ms_add-=1000
		s_add+=1
	while s_add>59:
		s_add-=60
		m_add+=1	
	if tempSlots+2>slots:
		createSlots(tempSlots+2-slots)
	$Inventory/ColorRect4/RichTextLabel.text="[font=res://Sprites/UI/chunky.ttf][font_size=24][color=#BBBBBB][outline_size=12][outline_color=#000000]DAMAGE="+str(dmg)+"\nFIRE RATE="+str(snapped(fr,0.01))+"\nMAG SIZE="+str(mag)+"\nTIME="+str(m_add).pad_zeros(2)+":"+str(s_add).pad_zeros(2)
	get_parent().damage=dmg
	get_parent().magazine=mag
	get_parent().fireRate=fr
	get_parent().time=time
	get_parent().updateWeaponStats()

func deleteSlots(n:int):
	for i in range(0,n):
		var child=$Slots.get_child($Slots.get_child_count()-i-1)
		if child.get_node("Item").texture:
			var item=preload("res://pickup.tscn").instantiate()
			item.get_node("Sprite2D").texture=child.get_node("Item").texture
			item.global_position=get_parent().global_position
			get_parent().get_parent().add_child(item)
		child.queue_free()
	slots-=n

func _on_inventory_mouse_entered() -> void:
	entered=true


func _on_inventory_mouse_exited() -> void:
	entered=false
