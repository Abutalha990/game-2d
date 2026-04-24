extends Camera2D

var shake_amount: float = 0.0
var shake_duration: float = 0.0
var shake_timer: float = 0.0
var base_offset: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	if shake_timer > 0.0:
		shake_timer -= delta
		var t := shake_timer / shake_duration
		var s := shake_amount * t
		offset = base_offset + Vector2(randf_range(-s, s), randf_range(-s, s))
	else:
		offset = base_offset

func shake(amount: float, duration: float) -> void:
	shake_amount = amount
	shake_duration = duration
	shake_timer = duration
