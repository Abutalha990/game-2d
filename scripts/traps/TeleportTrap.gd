extends Area2D
class_name TeleportTrap

@export var teleport_to: Vector2 = Vector2(100, 300)
# Positive = must be moving right to be safe; Negative = must be moving left to be safe
@export var safe_entry_direction: float = -1.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("player"):
		return
	var vx: float = body.velocity.x
	var is_safe := (vx != 0.0 and sign(vx) == sign(safe_entry_direction))
	if not is_safe:
		body.global_position = teleport_to
		body.velocity = Vector2.ZERO
