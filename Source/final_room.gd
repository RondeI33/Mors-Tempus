extends Node2D

var enemyCount:int=0
var playerEntered:bool=false
var enteredOnce:bool=false

func _ready():
	$Arrows.visible=true
	var main=get_parent().get_parent()
	$Arrows/UpArrow/CollisionShape2D.disabled=true
	$Arrows/UpArrow.visible=false
	$Arrows/DownArrow/CollisionShape2D.disabled=true
	$Arrows/DownArrow.visible=false
	$Arrows/LeftArrow/CollisionShape2D.disabled=true
	$Arrows/LeftArrow.visible=false
	$Arrows/RightArrow/CollisionShape2D.disabled=true
	$Arrows/RightArrow.visible=false
	var x=int(global_position.x/2000)
	var y=int(global_position.y/1160)-1
	if x>=0 and x<=15 and y>=0 and y<=15:
		if main.map[x][y]>0:
			$Arrows/UpArrow/CollisionShape2D.disabled=false
			$Arrows/UpArrow.visible=true	
	x=int(global_position.x/2000)
	y=int(global_position.y/1160)+1
	if x>=0 and x<=15 and y>=0 and y<=15:
		if main.map[x][y]>0:
			$Arrows/DownArrow/CollisionShape2D.disabled=false
			$Arrows/DownArrow.visible=true
	x=int(global_position.x/2000)-1
	y=int(global_position.y/1160)
	if x>=0 and x<=15 and y>=0 and y<=15:
		if main.map[x][y]>0:
			$Arrows/LeftArrow/CollisionShape2D.disabled=false
			$Arrows/LeftArrow.visible=true
	x=int(global_position.x/2000)+1
	y=int(global_position.y/1160)
	if x>=0 and x<=15 and y>=0 and y<=15:
		if main.map[x][y]>0:
			$Arrows/RightArrow/CollisionShape2D.disabled=false
			$Arrows/RightArrow.visible=true

func _process(_delta: float) -> void:
	if playerEntered and not $Enemies.get_child_count()==enemyCount :
		enemyCount=$Enemies.get_child_count()
		if get_parent().get_parent().get_node("Player").enemyCount==0 and enemyCount>0:
			$Arrows.visible=false
			get_parent().get_parent().get_node("Player").resetClock()
		if enemyCount==0:
			$Arrows.visible=true
			if get_parent().get_parent().get_node("Player").enemyCount>0 :
				get_parent().get_parent().get_node("Player/AnimationPlayer8").play("clear")
		get_parent().get_parent().get_node("Player").enemyCount=enemyCount




func _on_player_detect_body_entered(_body: Node2D) -> void:
	playerEntered=true
	enteredOnce=true


func _on_player_detect_body_exited(_body: Node2D) -> void:
	playerEntered=false
