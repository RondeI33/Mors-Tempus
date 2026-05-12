extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	var rW=randi_range(0,3)
	if rW==0:
		var weapon=preload("res://pickup_mauser.tscn").instantiate()
		add_child(weapon)
	if rW==1:
		var weapon=preload("res://pickup_rifle.tscn").instantiate()
		add_child(weapon)
	if rW==2:
		var weapon=preload("res://pickup_rpg.tscn").instantiate()
		add_child(weapon)
	if rW==3:
		var weapon=preload("res://pickup_shotgun.tscn").instantiate()
		add_child(weapon)
