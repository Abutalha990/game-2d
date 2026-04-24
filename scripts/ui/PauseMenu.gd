extends Control

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_resume_pressed() -> void:
	GameManager.set_paused(false)

func _on_restart_pressed() -> void:
	GameManager.set_paused(false)
	GameManager.load_current_level()

func _on_quit_title_pressed() -> void:
	GameManager.set_paused(false)
	GameManager.go_to_title()
