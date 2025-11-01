extends Node2D

var circle_position := Vector2()
var circle_raidus := 64

func _ready() -> void:
	circle_position = get_viewport_rect().size / 2 # place circle at center

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	if circle_position.distance_to(get_local_mouse_position()) > circle_raidus:
		draw_circle(circle_position, circle_raidus, Color.BLUE)
	else:
		draw_circle(circle_position, circle_raidus, Color.RED)
