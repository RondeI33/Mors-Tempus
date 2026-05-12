extends Sprite2D

# Load the custom images for the mouse cursor.


func updateCrosshair() -> void:
	var arrow=$".".duplicate()
	Input.set_custom_mouse_cursor(arrow.texture,Input.CURSOR_ARROW,Vector2(32,32))
