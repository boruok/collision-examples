extends Node2D

var map : Array[Array]
var map_size := Vector2i()
var cell_size := Vector2i(32, 32)

var player := Rect2i(0, 0, 32, 32)

func _ready() -> void:
	var window_size := get_viewport_rect().size
	map_size = Vector2i(window_size.x / cell_size.x, window_size.y / cell_size.y)

	# create map with random values (0 - void, 1 - obstacle)
	for x in map_size.x:
		map.append([])
		for y in map_size.y:
			map[x].append(1 if randf() < 0.3 else 0)

	# place player at random empty cell
	while true:
		var cell := Vector2i(randi_range(0, map_size.x-1), randi_range(0, map_size.y-1))
		if map[cell.x][cell.y] == 0:
			player.position = cell * cell_size
			break

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	for y in map_size.y:
		for x in map_size.x:
			var rect := Rect2i(Vector2i(x, y) * cell_size, cell_size)
			if map[x][y] == 0:
				draw_rect(rect, Color.BLACK, false, 2)
			else:
				draw_rect(rect, Color.RED, true)

	draw_rect(player, Color.GREEN)

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed:
			var next_cell := player.position / cell_size
			if event.keycode == KEY_UP:
				next_cell += Vector2i.UP
			elif event.keycode == KEY_DOWN:
				next_cell += Vector2i.DOWN
			elif event.keycode == KEY_LEFT:
				next_cell += Vector2i.LEFT
			elif event.keycode == KEY_RIGHT:
				next_cell += Vector2i.RIGHT

			# if next cell within map size
			if next_cell.x >= 0 and next_cell.x <= map_size.x-1 and next_cell.y >= 0 and next_cell.y <= map_size.y-1:
				# if next map cell is empty
				if map[next_cell.x][next_cell.y] == 0:
					player.position = next_cell * cell_size
