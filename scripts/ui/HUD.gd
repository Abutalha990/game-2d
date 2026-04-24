extends CanvasLayer

@onready var level_label: Label = $MarginContainer/HBoxContainer/LevelLabel
@onready var death_label: Label = $MarginContainer/HBoxContainer/DeathLabel
@onready var timer_label: Label = $MarginContainer/HBoxContainer/TimerLabel
@onready var hint_label: Label = $HintLabel
@onready var reverse_label: Label = $ReverseLabel
@onready var pause_menu: Control = $PauseMenu

func _ready() -> void:
	GameManager.level_changed.connect(_on_level_changed)
	GameManager.death_occurred.connect(_on_death)
	GameManager.game_paused.connect(_on_pause)
	_on_level_changed(GameManager.current_level)
	pause_menu.visible = false
	reverse_label.visible = false

func _process(_delta: float) -> void:
	timer_label.text = GameManager.get_time_string()
	reverse_label.visible = GameManager.controls_reversed

func _on_level_changed(level: int) -> void:
	level_label.text = "Level: %d / %d" % [level, GameManager.TOTAL_LEVELS]

func _on_death() -> void:
	death_label.text = "Deaths: %d" % GameManager.death_count

func _on_pause(p: bool) -> void:
	pause_menu.visible = p

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		GameManager.toggle_pause()
