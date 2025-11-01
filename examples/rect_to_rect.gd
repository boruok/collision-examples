extends Node2D

var big_rect := Rect2(0, 0, 128, 64)
var small_rect := Rect2(0, 0, 32, 16)

func _ready() -> void:
	big_rect.position = get_viewport_rect().size / 2 - big_rect.size / 2 # place big rect at center

func _process(delta: float) -> void:
	small_rect.position = get_local_mouse_position() # make small rect follow mouse
	queue_redraw()

func _draw() -> void:
	if big_rect.intersects(small_rect):
		draw_rect(big_rect, Color.RED)
	else:
		draw_rect(big_rect, Color.BLUE)

	draw_rect(small_rect, Color.WHITE)
