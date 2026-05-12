extends TextureRect
var mouseInGame:bool = true
var mouseOnFirstSlot:bool=false
var mouseOnSecondSlot:bool=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$WeaponSlot1/canvas.texture=preload("res://Sprites/UI/WeaponSlot.png")
	$WeaponSlot2/canvas.texture=preload("res://Sprites/UI/WeaponSlot.png")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	weaponSelect()

func weaponSelect():
	if Input.is_action_just_released("shoot"):
		if  mouseOnFirstSlot:
			get_parent().definitiveSwitchSword()
		if  mouseOnSecondSlot:
			get_parent().definitiveSwitchWeapon()
	if Input.is_action_just_pressed("sword"):
		$AnimationPlayer.play("weapon1")
	if Input.is_action_just_pressed("weapon"):
		$AnimationPlayer2.play("weapon2")
	if Input.is_action_just_released("Loser"):
		get_parent().get_node("AnimationPlayer7").play("death")
func _on_weapon_slot_1_mouse_entered() -> void:
	mouseOnFirstSlot=true
	$WeaponSlot1/canvas.texture=preload("res://Sprites/UI/WeaponSlotSelected.png")


func _on_weapon_slot_1_mouse_exited() -> void:
	mouseOnFirstSlot=false
	$WeaponSlot1/canvas.texture=preload("res://Sprites/UI/WeaponSlot.png")


func _on_weapon_slot_2_mouse_shape_entered(_shape_idx: int) -> void:
	mouseOnSecondSlot=true
	$WeaponSlot2/canvas.texture=preload("res://Sprites/UI/WeaponSlotSelected.png")


func _on_weapon_slot_2_mouse_shape_exited(_shape_idx: int) -> void:
	mouseOnSecondSlot=false
	$WeaponSlot2/canvas.texture=preload("res://Sprites/UI/WeaponSlot.png")


func _on_mouse_detect_mouse_entered() -> void:
	mouseInGame=true


func _on_mouse_detect_mouse_exited() -> void:
	mouseInGame=false
