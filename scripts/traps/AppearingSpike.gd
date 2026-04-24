extends Node2D
class_name AppearingSpike

@export var trigger_distance: float = 180.0
@export var delay: float = 0.3

var triggered: bool = false
var delay_timer: float = 0.0
var visible_spike: bool = false

func _process(delta: float) -> void:
	if triggered:
		return
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return
	var dist := global_position.distance_to(players[0].global_position)
	if dist < trigger_distance:
		triggered = true
		delay_timer = delay

func _physics_process(delta: float) -> void:
	if not triggered or visible_spike:
		return
	delay_timer -= delta
	if delay_timer <= 0.0:
		visible_spike = true
		_show_spike()

func _show_spike() -> void:
	for child in get_children():
		if child is Polygon2D:
			child.visible = true
		elif child is Area2D:
			child.monitoring = true
	_shake()

func _shake() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam and cam.has_method("shake"):
		cam.shake(5.0, 0.2)
