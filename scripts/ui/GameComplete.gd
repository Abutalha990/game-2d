extends Control

@onready var time_label: Label = $VBoxContainer/TimeLabel
@onready var deaths_label: Label = $VBoxContainer/DeathsLabel

func _ready() -> void:
	GameManager.set_paused(false)
	time_label.text = "Time: %s" % GameManager.get_time_string()
	deaths_label.text = "Deaths: %d" % GameManager.death_count

func _on_play_again_pressed() -> void:
	GameManager.start_game(1)

func _on_title_pressed() -> void:
	GameManager.go_to_title()
