extends Node

signal level_changed(level_num)
signal death_occurred
signal game_paused(paused)

const TOTAL_LEVELS := 15
const LEVEL_SCENE_PATH := "res://scenes/levels/Level%d.tscn"
const TITLE_SCENE := "res://scenes/main/TitleScreen.tscn"
const COMPLETE_SCENE := "res://scenes/main/GameComplete.tscn"

var current_level: int = 1
var death_count: int = 0
var elapsed_time: float = 0.0
var is_paused: bool = false
var timer_active: bool = false
var controls_reversed: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta: float) -> void:
	if timer_active and not is_paused:
		elapsed_time += delta

func start_game(level: int = 1) -> void:
	current_level = level
	death_count = 0
	elapsed_time = 0.0
	controls_reversed = false
	timer_active = true
	load_current_level()

func load_current_level() -> void:
	controls_reversed = false
	var path := LEVEL_SCENE_PATH % current_level
	get_tree().change_scene_to_file(path)
	emit_signal("level_changed", current_level)

func restart_level() -> void:
	controls_reversed = false
	death_count += 1
	emit_signal("death_occurred")
	get_tree().reload_current_scene()

func die() -> void:
	controls_reversed = false
	death_count += 1
	emit_signal("death_occurred")

func next_level() -> void:
	controls_reversed = false
	if current_level >= TOTAL_LEVELS:
		timer_active = false
		get_tree().change_scene_to_file(COMPLETE_SCENE)
	else:
		current_level += 1
		load_current_level()

func go_to_title() -> void:
	timer_active = false
	controls_reversed = false
	get_tree().change_scene_to_file(TITLE_SCENE)

func set_paused(p: bool) -> void:
	is_paused = p
	get_tree().paused = p
	emit_signal("game_paused", p)

func toggle_pause() -> void:
	set_paused(not is_paused)

func get_time_string() -> String:
	var minutes := int(elapsed_time) / 60
	var seconds := int(elapsed_time) % 60
	var ms := int((elapsed_time - floor(elapsed_time)) * 100)
	return "%02d:%02d.%02d" % [minutes, seconds, ms]
