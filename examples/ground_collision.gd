extends Node2D

var ground := Rect2(0, 0, 256, 1)
var player := Rect2(0,0, 32, 64)
var player_velocity := Vector2()
var gravity := 128

func _ready() -> void:
	var window_size := get_viewport_rect().size
	ground.position = Vector2(window_size.x / 2 - ground.end.x / 2, window_size.y / 2) # ground at center
	player.position = Vector2(window_size.x / 2 - player.end.x / 2, 0) # player at center

func _process(delta: float) -> void:
	# apply gravity
	player_velocity.y += gravity * delta

	# check collision
	if player.end.y > ground.position.y:
		player.position.y = ground.position.y - player.size.y
		player_velocity.y = 0

	# appply movement
	player.position += player_velocity * delta
	queue_redraw()

func _draw() -> void:
	draw_rect(ground, Color.BLACK)
	draw_rect(player, Color.GREEN)

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed:
			player_velocity.y -= 128
