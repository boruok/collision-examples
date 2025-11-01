extends Node

@export var _examples : Array[PackedScene]

var _example_idx := 0
var _example : Node2D

func _ready() -> void:
	var switch_example := func(offset: int) -> void:
		_example_idx += offset
		_example_idx %= _examples.size()
		if _example: _example.queue_free()
		_example = _examples[_example_idx].instantiate()
		add_child(_example, true)
		$UI/TitleLabel.text = _example.name

	$UI/PrevButton.button_down.connect(func(): switch_example.call(-1))
	$UI/NextButton.button_down.connect(func(): switch_example.call(1))
	switch_example.call(_example_idx)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_ESCAPE:
			get_tree().quit()
		elif event.keycode == KEY_F2:
			get_tree().reload_current_scene()
