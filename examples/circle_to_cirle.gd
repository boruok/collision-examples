extends Node2D

var big_circle_position := Vector2()
var big_circle_radius := 128

var small_circle_position := Vector2()
var small_circle_radius := 32

func _ready() -> void:
	big_circle_position = get_viewport_rect().size / 2 # place big circle at center
	print(editor_description)

func _process(delta: float) -> void:
	small_circle_position = get_local_mouse_position() # make small circle follow mouse
	queue_redraw()

func _draw() -> void:
	if big_circle_position.distance_to(small_circle_position) < big_circle_radius + small_circle_radius:
		draw_circle(big_circle_position, big_circle_radius, Color.RED)
	else:
		draw_circle(big_circle_position, big_circle_radius, Color.BLUE)

	draw_circle(small_circle_position, small_circle_radius, Color.WHITE)
