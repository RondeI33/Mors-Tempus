extends Node2D


var easy:bool=false
var normal:bool=false
var back:bool=false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
			back=true
			$Click.play()
	if Input.is_action_just_pressed("shoot"):
		if easy or normal or back:
			$Click.play()
			

func _on_area_2d_2_mouse_entered() -> void:
	easy=true
	$Button.play()
	$HeartPlayer.speed_scale=0.5
	$Area2D2/Easy.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#11FF11]EASY"
	$Info.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#FFFFFF][center]For newcomers that are not familiar with standard game mechanics and controls."


func _on_area_2d_2_mouse_exited() -> void:
	easy=false
	
	$HeartPlayer.speed_scale=1
	$Area2D2/Easy.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#CCCCCC]EASY"
	$Info.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#FFFFFF][center]"


func _on_area_2d_3_mouse_entered() -> void:
	$HeartPlayer.speed_scale=2
	$Button.play()
	normal=true
	$Area2D3/Normal.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#EFD28D]NORMAL"
	$Info.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#FFFFFF][center]For players familiarized with controls and standard mechanics of the game."


func _on_area_2d_3_mouse_exited() -> void:
	$HeartPlayer.speed_scale=1
	normal=false
	$Area2D3/Normal.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#CCCCCC]NORMAL"
	$Info.text="[font=res://Sprites/UI/chunky.ttf][font_size=32][color=#FFFFFF][center]"


func _on_area_2d_4_mouse_entered() -> void:
	back=true
	$Button.play()
	$Area2D4/Back.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#FFFFFF]BACK"

func _on_area_2d_4_mouse_exited() -> void:
	back=false
	$Area2D4/Back.text="[font=res://Sprites/UI/glasgow.ttf][font_size=120][color=#CCCCCC]BACK"


func _on_click_finished() -> void:
	if back:
		var menu=load("res://menu.tscn").instantiate()
		get_parent().add_child(menu)
		queue_free.call_deferred()
		
	elif normal:
		get_parent().easy=false
		get_parent().get_node("AnimationPlayer").play("1")
		queue_free.call_deferred()
	elif easy:
		get_parent().easy=true
		get_parent().get_node("AnimationPlayer").play("1")
		queue_free.call_deferred()
