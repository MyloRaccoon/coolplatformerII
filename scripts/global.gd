extends Node

var player_tscn := preload("res://scenes/player.tscn")
var player: Player

const levels := [
	"res://scenes/maps/level_1.tscn",
	"res://scenes/maps/level_2.tscn"
]
var current_level := 0

func _ready() -> void:
	if get_tree().current_scene is Map:
		instantiate_player()

func instantiate_player() -> void:
	var current_scene = get_tree().current_scene
	player = player_tscn.instantiate()
	player.connect("dead", _on_player_dead)
	player.connect("won", _on_player_win)
	player.position = current_scene.spawn_point
	current_scene.add_child(player)

func _on_player_dead():
	get_tree().change_scene_to_file(levels[current_level])
	await get_tree().scene_changed
	instantiate_player()

func _on_player_win():
	next_level()

func start_game():
	current_level = 0
	get_tree().change_scene_to_file(levels[current_level])
	await get_tree().scene_changed
	instantiate_player()

func next_level():
	current_level += 1
	if current_level >= levels.size():
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
		return
	get_tree().change_scene_to_file(levels[current_level])
	await get_tree().scene_changed
	instantiate_player()
	
