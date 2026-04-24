extends Area2D
class_name GravityZone

@export var jump_multiplier: float = 1.8

func _ready() -> void:
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

func _on_enter(body: Node) -> void:
	if body.is_in_group("player") and body.has_method("set_high_jump"):
		body.set_high_jump(jump_multiplier)

func _on_exit(body: Node) -> void:
	if body.is_in_group("player") and body.has_method("set_high_jump"):
		body.set_high_jump(1.0)
