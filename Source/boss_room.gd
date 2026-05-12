extends Node2D

var enemyCount:int=0
var playerEntered:bool=false
var enteredOnce:bool=false

func _ready():
	pass

func _process(_delta: float) -> void:
	if playerEntered and not $Enemies.get_child_count()==enemyCount :
		enemyCount=$Enemies.get_child_count()
		if get_parent().get_parent().get_node("Player").enemyCount==0 and enemyCount>0:
			get_parent().get_parent().get_node("Player").resetClock()
		if enemyCount==0:
			if not get_parent().get_parent().get_node("Player").youDidIT:
				get_parent().get_parent().get_node("Player/AnimationPlayer10").play("youdidit")
			else:
				get_parent().get_parent().get_node("Player/AnimationPlayer7").play("death")
		get_parent().get_parent().get_node("Player").enemyCount=enemyCount




func _on_player_detect_body_entered(_body: Node2D) -> void:
	playerEntered=true
	enteredOnce=true


func _on_player_detect_body_exited(_body: Node2D) -> void:
	playerEntered=false
