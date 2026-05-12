extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if get_parent().get_parent().get_node("Enemies").get_child_count()==0:
		body.global_position.x=$Sprite2D.global_position.x-245
		body.get_parent().updateRoom(body.get_parent().playerRoom.x-1,body.get_parent().playerRoom.y)
