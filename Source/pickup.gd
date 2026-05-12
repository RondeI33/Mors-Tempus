extends Area2D

var player:Node2D

func _ready() -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)

func _process(_delta: float) -> void:
	if $Select.visible and Input.is_action_just_pressed("pickup") and not $Sprite2D.texture==null:
		if player.get_node("Inventory").addItem($Sprite2D.texture):
			player.get_node("Pickup").play()
			queue_free()
func _on_body_entered(body: Node2D) -> void:
	$Select.visible=true
	$Sprite2D.modulate=Color(1,1,1,1)
	player=body

func _on_body_exited(_body: Node2D) -> void:
	$Select.visible=false
	$Sprite2D.modulate=Color(0.7,0.7,0.7,1)
