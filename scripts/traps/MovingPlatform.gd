extends AnimatableBody2D
class_name MovingPlatform

@export var move_distance: float = 160.0
@export var move_speed: float = 80.0
@export var move_horizontal: bool = true
@export var activate_on_land: bool = false

var active: bool = true
var traveled: float = 0.0
var direction: float = 1.0

func activate() -> void:
	active = true

func _physics_process(delta: float) -> void:
	if not active:
		return
	var step := move_speed * delta * direction
	traveled += abs(step)
	var move_vec := Vector2(step, 0) if move_horizontal else Vector2(0, step)
	move_and_collide(move_vec)
	if traveled >= move_distance:
		traveled = 0.0
		direction *= -1.0
