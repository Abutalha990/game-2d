extends StaticBody2D
class_name DisappearingPlatform

@export var trigger_distance: float = 200.0
@export var disappear_delay: float = 0.6

var triggered: bool = false
var timer: float = 0.0
var gone: bool = false

func _process(delta: float) -> void:
	if triggered:
		if not gone:
			timer -= delta
			# blink warning
			var vis := _get_visual()
			if vis:
				vis.visible = fmod(timer * 8.0, 1.0) > 0.4
			if timer <= 0.0:
				gone = true
				_hide_all()
		return
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return
	var p := players[0]
	# Trigger when player is above and moving upward toward platform
	if p.velocity.y < -30 and p.global_position.distance_to(global_position) < trigger_distance:
		triggered = true
		timer = disappear_delay

func _hide_all() -> void:
	for child in get_children():
		if child is CollisionShape2D:
			child.disabled = true
		elif child is ColorRect:
			child.visible = false

func _get_visual() -> ColorRect:
	for child in get_children():
		if child is ColorRect:
			return child
	return null
