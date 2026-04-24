extends AnimatableBody2D
class_name MovingWall

@export var push_distance: float = 200.0
@export var push_speed: float = 250.0
@export var push_direction: Vector2 = Vector2(1, 0)

var triggered: bool = false
var traveled: float = 0.0
var moving: bool = false

func _on_trigger(body: Node) -> void:
	if body.is_in_group("player") and not triggered:
		triggered = true
		moving = true

func _physics_process(delta: float) -> void:
	if not moving:
		return
	var step := push_speed * delta
	move_and_collide(push_direction * step)
	traveled += step
	if traveled >= push_distance:
		moving = false
