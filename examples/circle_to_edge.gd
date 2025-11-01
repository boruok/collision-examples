extends Node2D

var ball_position := Vector2()
var ball_radius := 32
var ball_velocity := Vector2(256, 256)

var window_size := Vector2()

func _ready() -> void:
 	# place ball at center
	window_size = get_viewport().get_visible_rect().size
	ball_position = Vector2(
		randf_range(ball_radius, window_size.x - ball_radius),
		randf_range(ball_radius, window_size.y - ball_radius))

func _process(delta: float) -> void:
	# left or right side
	if ball_position.x < 0 + ball_radius or ball_position.x > window_size.x - ball_radius:
		ball_velocity.x *= -1
	# top or bottom side
	if ball_position.y < 0 + ball_radius or ball_position.y > window_size.y - ball_radius:
		ball_velocity.y *= -1

	# apply movement
	ball_position += ball_velocity * delta
	queue_redraw()

func _draw() -> void:
	draw_circle(ball_position, ball_radius, Color.BLUE)
