extends Node2D

var obstacles : Array[Rect2]
var small_rect := Rect2(0, 0, 32, 32)
var small_rect_velocity := Vector2(64, 64)

var window_size := Vector2()

func _ready() -> void:
	window_size = get_viewport_rect().size

	# create 10 rects at random position within window
	for i in 10:
		var rect := Rect2(0, 0, 32, 32)
		rect.position = Vector2(
			randf_range(rect.size.x, window_size.x-rect.size.x),
			randf_range(rect.size.y, window_size.y-rect.size.y))
		obstacles.append(rect)

func _process(delta: float) -> void:
	# bounce from rects
	for obstacle in obstacles:
		if small_rect.intersects(obstacle):
			var overlap := obstacle.intersection(small_rect)
			if overlap.size.x < overlap.size.y:
				small_rect_velocity.x *= -1
			else:
				small_rect_velocity.y *= -1

	# bounce from walls
	if small_rect.position.x < 0 or small_rect.end.x > window_size.x:
		small_rect_velocity.x *= -1
	if small_rect.position.y < 0 or small_rect.end.y > window_size.y:
		small_rect_velocity.y *= -1

	# apply movement
	small_rect.position += small_rect_velocity * delta
	queue_redraw()

func _draw() -> void:
	for obstacle in obstacles:
		draw_rect(obstacle, Color.BLUE)
	draw_rect(small_rect, Color.WHITE)
