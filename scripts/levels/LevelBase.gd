extends Node2D
class_name LevelBase

@export var level_number: int = 1
@export var level_hint: String = ""

var hud: CanvasLayer = null

func _ready() -> void:
	GameManager.controls_reversed = false
	_setup_hud()
	_on_level_ready()

func _setup_hud() -> void:
	var hud_scene := load("res://scenes/ui/HUD.tscn")
	hud = hud_scene.instantiate()
	add_child(hud)

func _on_level_ready() -> void:
	pass

func get_player() -> CharacterBody2D:
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return null
	return players[0]
