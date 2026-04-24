extends Area2D
class_name ButtonTrap

@export var trap_target_paths: Array[NodePath] = []
@export var button_label_text: String = "PRESS ME"

var activated: bool = false
var traps: Array[Node] = []

@onready var label: Label = $Label

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if label:
		label.text = button_label_text
	for path in trap_target_paths:
		var node := get_node_or_null(path)
		if node:
			traps.append(node)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player") and not activated:
		activated = true
		_activate_traps()

func _activate_traps() -> void:
	for trap in traps:
		if trap.has_method("trigger"):
			trap.trigger()
		elif trap.has_method("activate"):
			trap.activate()
		else:
			trap.visible = true
	_shake()

func _shake() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam and cam.has_method("shake"):
		cam.shake(6.0, 0.25)
