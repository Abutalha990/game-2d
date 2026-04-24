extends StaticBody2D
class_name InvisibleBlockTrap

@export var appear_on_jump: bool = false
@export var horizontal_trigger_range: float = 100.0

var appeared: bool = false

func _ready() -> void:
	for child in get_children():
		if child is CollisionShape2D:
			child.disabled = true

func _appear() -> void:
	if appeared:
		return
	appeared = true
	for child in get_children():
		if child is CollisionShape2D:
			child.disabled = false

func _process(_delta: float) -> void:
	if appeared or not appear_on_jump:
		return
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return
	var p := players[0]
	# Appear when player is jumping upward and directly below this block
	if p.velocity.y < 0 and abs(p.global_position.x - global_position.x) < horizontal_trigger_range:
		_appear()
