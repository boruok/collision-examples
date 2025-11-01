extends Node2D

var rect := Rect2(0, 0, 128, 64)

func _ready() -> void:
	rect.position = get_viewport_rect().size / 2 - rect.size / 2 # place rect at center

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	if rect.has_point(get_local_mouse_position()):
		draw_rect(rect, Color.RED)
	else:
		draw_rect(rect, Color.BLUE)
