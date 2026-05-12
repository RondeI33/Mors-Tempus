extends Area2D

var inSlot:bool=false
var grab:bool=false
func _process(_delta: float) -> void:
	var path=$Item.texture
	if Input.is_action_just_pressed("shoot") and inSlot and not $Item.texture==null:
		get_parent().get_parent().get_parent().get_node("Pickup").play()
		grab=true
		updateBagSize()
	if grab==true:
		$Item.global_position=get_global_mouse_position()
	if Input.is_action_just_released("shoot") and grab==true:
		grab=false
		if inSlot:
			$Item.global_position=global_position+Vector2(32,32)
			get_parent().get_parent().updateStats()
		else:
			get_parent().get_parent().fitInSlot(path,$Item.global_position)
			$Item.global_position=global_position+Vector2(32,32)
			$Item.texture=null
			get_parent().get_parent().updateStats()
			
func updateBagSize():
	if $Item.texture==preload("res://Sprites/Upgrades/Bag1.png"):
		get_parent().get_parent().deleteSlots(2)
	elif $Item.texture==preload("res://Sprites/Upgrades/Bag2.png"):
		get_parent().get_parent().deleteSlots(4)
	elif $Item.texture==preload("res://Sprites/Upgrades/Bag3.png"):
		get_parent().get_parent().deleteSlots(6)

func _on_mouse_entered() -> void:
	$Sprite2D.texture=preload("res://Sprites/Upgrades/slotHIghlighted.png")
	inSlot=true


func _on_mouse_exited() -> void:
	$Sprite2D.texture=preload("res://Sprites/Upgrades/slot.png")
	inSlot=false
