extends StaticBody2D
class_name FallingPlatform

@export var fall_delay: float = 0.4
@export var fall_speed: float = 400.0

var triggered: bool = false
var falling: bool = false
var timer: float = 0.0
var flash_t: float = 0.0

func trigger() -> void:
	if triggered:
		return
	triggered = true
	timer = fall_delay

func _physics_process(delta: float) -> void:
	if not triggered:
		return
	if not falling:
		timer -= delta
		flash_t += delta * 12.0
		var vis := _get_visual()
		if vis:
			vis.color = Color(1.0, 0.5 + sin(flash_t) * 0.3, 0.0, 1.0)
		if timer <= 0.0:
			falling = true
	else:
		global_position.y += fall_speed * delta
		if global_position.y > 900:
			queue_free()

func _get_visual() -> ColorRect:
	for child in get_children():
		if child is ColorRect:
			return child
	return null
