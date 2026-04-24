extends Control

func _ready() -> void:
	GameManager.set_paused(false)
	GameManager.controls_reversed = false

func _on_play_pressed() -> void:
	GameManager.start_game(1)

func _on_quit_pressed() -> void:
	get_tree().quit()
