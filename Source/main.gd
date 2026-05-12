extends Node2D

var map= []
var width = 16
var height = 16
var playerPosition:Vector2
var playerRoom:Vector2
var level=1
var missedRooms=0
var allRooms:Array
var easy:bool=false
func _ready():
	map=Array()
	map.resize(width);
	for i in range(width):
		map[i]=Array()
		map[i].resize(height)
		for j in range(height):
			map[i][j]=0
	var menu=preload("res://menu.tscn").instantiate()
	add_child(menu)




func setScenePosition():
	$Intro.global_position=playerRoom*Vector2(2000,1160)


func generateLevel3():
	$Level2Music.stop()
	get_node("Player/Erus").global_position=Vector2(0,0)
	for i in $Rooms.get_children():
		i.queue_free()
	for i in range(width):
		for j in range(height):
			map[i][j]=0
	map[0][0]=1
	playerRoom=Vector2(0,0)
	playerPosition=Vector2(0,0)*Vector2(2000,1160)
	get_node("Player").global_position=playerPosition+Vector2(960,848)
	get_node("Player").setTopLevel(playerPosition)
	createBoss.call_deferred()

func createBoss():
	var final=preload("res://boss_room.tscn").instantiate()
	final.global_position=Vector2(0,0)
	$Rooms.add_child(final)
	$Level3Music.play()

func generateLevel2():
	$Level1Music.stop()
	randomize()
	missedRooms=0
	level=2
	for i in $Rooms.get_children():
		i.queue_free()
	for i in range(width):
		for j in range(height):
			map[i][j]=0
	allRooms.clear()
	var roomCount=randi_range(16,30)
	var currentRoom=Vector2(randi_range(0,15),randi_range(0,15))
	roomCount-=1 
	map[currentRoom.x][currentRoom.y]=1
	allRooms.append(Vector2(currentRoom))
	while roomCount>0:
		var possibleRooms:Array
		var test=Vector2(currentRoom.x-1,currentRoom.y)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x+1,currentRoom.y)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x,currentRoom.y-1)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x,currentRoom.y+1)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		if possibleRooms.size()>0:
			var roomChosen=possibleRooms[randi_range(0,possibleRooms.size()-1)]
			map[roomChosen.x][roomChosen.y]=1
			currentRoom=roomChosen
			allRooms.append(Vector2(currentRoom))
			roomCount-=1
			missedRooms=0
		else:
			missedRooms+=1
			currentRoom=allRooms[allRooms.size()-1-missedRooms]
	spawnMap2.call_deferred()


func createMenu():
	$MenuMusic.play()
	for i in $Rooms.get_children():
		i.queue_free()
	for i in range(width):
		for j in range(height):
			map[i][j]=0
	var menu=preload("res://menu.tscn").instantiate()
	add_child(menu)



func generateLevel1():
	$MenuMusic.stop()
	randomize()
	missedRooms=0
	for i in $Rooms.get_children():
		i.queue_free()
	for i in range(width):
		for j in range(height):
			map[i][j]=0
	allRooms.clear()
	var roomCount=randi_range(9,16)
	var currentRoom=Vector2(randi_range(0,15),randi_range(0,15))
	roomCount-=1 
	map[currentRoom.x][currentRoom.y]=1
	allRooms.append(Vector2(currentRoom))
	while roomCount>0:
		var possibleRooms:Array
		var test=Vector2(currentRoom.x-1,currentRoom.y)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x+1,currentRoom.y)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x,currentRoom.y-1)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		test=Vector2(currentRoom.x,currentRoom.y+1)
		if test.x<=15 and test.x>=0 and test.y<=15 and test.y>=0:
			if map[test.x][test.y]==0:
				possibleRooms.append(Vector2(test.x,test.y))
		if possibleRooms.size()>0:
			var roomChosen=possibleRooms[randi_range(0,possibleRooms.size()-1)]
			map[roomChosen.x][roomChosen.y]=1
			currentRoom=roomChosen
			allRooms.append(Vector2(currentRoom))
			roomCount-=1
			missedRooms=0
		else:
			missedRooms+=1
			currentRoom=allRooms[allRooms.size()-1-missedRooms]
	spawnMap.call_deferred()


func spawnMap():
	var tempRooms:Array=allRooms
	randomize()
	var rand=randi_range(1,tempRooms.size()-2)
	var shop=preload("res://shop.tscn").instantiate()
	shop.global_position=Vector2(2000*allRooms[rand].x,1160*allRooms[rand].y)
	$Rooms.add_child(shop)
	tempRooms.remove_at(rand)
	for i in range(0,2):
		randomize()
		rand=randi_range(1,tempRooms.size()-2-i)
		var itemRoom=preload("res://rooms/item_room.tscn").instantiate()
		itemRoom.global_position=Vector2(2000*tempRooms[rand].x,1160*tempRooms[rand].y)
		$Rooms.add_child(itemRoom)
		tempRooms.remove_at(rand)
	rand=randi_range(1,tempRooms.size()-2)
	var rareItemRoom=preload("res://rooms/item_room_rare.tscn").instantiate()
	rareItemRoom.global_position=Vector2(2000*allRooms[rand].x,1160*allRooms[rand].y)
	$Rooms.add_child(rareItemRoom)
	tempRooms.remove_at(rand)
	for i in range(1,tempRooms.size()-1):
		randomize()
		var roomRand=randi_range(1,40)
		var room=load("res://rooms/"+str(roomRand+1)+".tscn").instantiate()
		room.global_position=Vector2(2000*allRooms[i].x,1160*allRooms[i].y)
		$Rooms.add_child(room)
	var start=preload("res://rooms/1.tscn").instantiate()
	start.global_position=Vector2(2000*allRooms[0].x,1160*allRooms[0].y)
	$Rooms.add_child(start)
	var final=preload("res://final_room.tscn").instantiate()
	final.global_position=Vector2(2000*allRooms[allRooms.size()-1].x,1160*allRooms[allRooms.size()-1].y)
	$Rooms.add_child(final)
	var player=preload("res://player.tscn").instantiate()
	playerRoom=allRooms[0]
	playerPosition=allRooms[0]*Vector2(2000,1160)
	player.global_position=playerPosition+Vector2(960,488)
	player.setTopLevel(playerPosition)
	add_child(player)
	$Level1Music.play()

func spawnMap2():
	var tempRooms:Array=allRooms
	var rand
	for i in range(0,2):
		randomize()
		rand=randi_range(1,tempRooms.size()-2-i)
		var shop=preload("res://shop.tscn").instantiate()
		shop.global_position=Vector2(2000*tempRooms[rand].x,1160*tempRooms[rand].y)
		$Rooms.add_child(shop)
		tempRooms.remove_at(rand)
	for i in range(0,4):
		randomize()
		rand=randi_range(1,tempRooms.size()-2-i)
		var itemRoom=preload("res://rooms/item_room.tscn").instantiate()
		itemRoom.global_position=Vector2(2000*tempRooms[rand].x,1160*tempRooms[rand].y)
		$Rooms.add_child(itemRoom)
		tempRooms.remove_at(rand)
	for i in range(0,2):
		randomize()
		rand=randi_range(1,tempRooms.size()-2-i)
		var rareItemRoom=preload("res://rooms/item_room_rare.tscn").instantiate()
		rareItemRoom.global_position=Vector2(2000*tempRooms[rand].x,1160*tempRooms[rand].y)
		$Rooms.add_child(rareItemRoom)
		tempRooms.remove_at(rand)
	for i in range(1,tempRooms.size()-1):
		randomize()
		var roomRand=randi_range(1,40)
		var room=load("res://rooms/"+str(roomRand+1)+".tscn").instantiate()
		room.global_position=Vector2(2000*allRooms[i].x,1160*allRooms[i].y)
		$Rooms.add_child(room)
	var start=preload("res://rooms/1.tscn").instantiate()
	start.global_position=Vector2(2000*allRooms[0].x,1160*allRooms[0].y)
	$Rooms.add_child(start)	
	var final=preload("res://final_room_2.tscn").instantiate()
	final.global_position=Vector2(2000*allRooms[allRooms.size()-1].x,1160*allRooms[allRooms.size()-1].y)
	$Rooms.add_child(final)
	playerRoom=allRooms[0]
	playerPosition=allRooms[0]*Vector2(2000,1160)
	get_node("Player").global_position=playerPosition+Vector2(960,488)
	get_node("Player").setTopLevel(playerPosition)
	$Level2Music.play()
func updateRoom(x,y):
	playerPosition=Vector2(x*2000,y*1160)
	get_node("Player").setTopLevel(playerPosition)
	playerRoom=Vector2(x,y)

func printMap():
	var mapText:String=""
	for i in range(width):
		mapText+="\n"
		for j in range(height):
			mapText+=str(map[i][j])
			
	print(mapText)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
