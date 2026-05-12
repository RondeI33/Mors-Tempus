extends Area2D
const SPEED=450
var damage=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage=randi_range(6,13)
	$RichTextLabel.rotation_degrees-=rotation_degrees
	$RichTextLabel.text="[font=res://Sprites/UI/chunky.ttf][font_size=28+damage][color=#FF3333][outline_size=12] "+str(damage)
	$RichTextLabel/CollisionShape2D.reparent($".")

func _physics_process(delta: float) -> void:
	position += transform.x * SPEED * delta
	

func _on_area_entered(area: Area2D) -> void:
	if area.name=="PlayerHitDetection":
		area.get_parent().takeDamage(damage*1000)
	if area.name=="SwordHitDetection":
		area.get_parent().get_parent().get_parent().addDamage(damage*1000)
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if not body.name=="Player":	
		queue_free()
