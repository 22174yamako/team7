extends Control


@export var game_scene_path: String = "res://my_world.tscn"
var _is_changing: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if _is_changing:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		_is_changing = true
		get_tree().change_scene_to_file(game_scene_path)
