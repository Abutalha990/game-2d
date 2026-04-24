extends Area2D
class_name ReverseControlZone

@export var show_warning: bool = true

@onready var warning_label: Label = $WarningLabel if has_node("WarningLabel") else null

func _ready() -> void:
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

func _on_enter(body: Node) -> void:
	if body.is_in_group("player"):
		GameManager.controls_reversed = true

func _on_exit(body: Node) -> void:
	if body.is_in_group("player"):
		GameManager.controls_reversed = false
