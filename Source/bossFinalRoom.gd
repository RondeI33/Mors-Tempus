extends Area2D
var player

func play():
	player.canMove=true
	player.get_parent().get_node("AnimationPlayer").play("3")


func _on_body_entered(body: Node2D) -> void:
	player=body
	player.canMove=false
	player.get_node("AnimationPlayer").play("Idle")
	$AnimationPlayer.play("enter")
	
	
