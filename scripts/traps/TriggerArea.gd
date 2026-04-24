extends Area2D
class_name TriggerArea

signal triggered

@export var trigger_once: bool = true
@export var target_path: NodePath = ""

var has_triggered: bool = false
var target: Node = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if target_path != "":
		target = get_node_or_null(target_path)

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("player"):
		return
	if trigger_once and has_triggered:
		return
	has_triggered = true
	emit_signal("triggered")
	if target and target.has_method("trigger"):
		target.trigger()
	if target and target.has_method("activate"):
		target.activate()
