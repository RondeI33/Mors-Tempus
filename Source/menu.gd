extends Node2D

var start:bool=false
var HTP:bool
var exit:bool

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		if start or HTP or exit:
			$Click.play()


func _on_area_2d_mouse_entered() -> void:
	$AnimationPlayer.play("Start")
	$Button.play()
	start=true


func _on_area_2d_mouse_exited() -> void:
	$AnimationPlayer.play_backwards("Start")
	start=false
	


func _on_area_2d_2_mouse_entered() -> void:
	$AnimationPlayer2.play("HTP")
	$Button.play()
	HTP=true
	


func _on_area_2d_2_mouse_exited() -> void:
	$AnimationPlayer2.play_backwards("HTP")
	HTP=false
	




func _on_area_2d_3_mouse_entered() -> void:
	$AnimationPlayer3.play("Exit")
	$Button.play()
	exit=true


func _on_area_2d_3_mouse_exited() -> void:
	$AnimationPlayer3.play_backwards("Exit")
	exit=false


func _on_click_finished() -> void:
	if exit:
		get_tree().quit()
	elif start:
		var dif=preload("res://difficulty.tscn").instantiate()
		get_parent().add_child(dif)
		queue_free()
	elif HTP:
		var dif=preload("res://htp.tscn").instantiate()
		get_parent().add_child(dif)
		queue_free()
