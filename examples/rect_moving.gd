extends Node2D

var big_rect := Rect2(0, 0, 128, 64)
var small_rect := Rect2(0, 0, 64, 32)
var small_rect_velocity := Vector2(64, 64)

var window_size := Vector2()

func _ready() -> void:
	window_size = get_viewport_rect().size
	big_rect.position = get_viewport_rect().size / 2 - big_rect.size / 2 # place big rect at center

func _process(delta: float) -> void:
	# bounce from rect
	if small_rect.intersects(big_rect):
		var overlap := big_rect.intersection(small_rect)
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
	draw_rect(big_rect, Color.BLUE)
	draw_rect(small_rect, Color.WHITE)
