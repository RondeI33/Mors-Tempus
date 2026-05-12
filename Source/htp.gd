extends Node2D
var back:bool=false


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
			back=true
			$Click.play()
	if Input.is_action_just_pressed("shoot"):
		if back:
			$Click.play()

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
