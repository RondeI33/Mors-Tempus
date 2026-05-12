extends Area2D


func _on_body_entered(body: Node2D) -> void:
	body.get_parent().get_node("AnimationPlayer").play("2")
