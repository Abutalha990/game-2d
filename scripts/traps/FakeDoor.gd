extends Node2D
class_name FakeDoor

@export var move_away_distance: float = 200.0
@export var move_speed: float = 180.0
@export var trigger_distance: float = 100.0

var moving: bool = false
var done_moving: bool = false
var traveled: float = 0.0
var real_door_node: Node = null

var visual: ColorRect
var label: Label

func _ready() -> void:
	visual = ColorRect.new()
	visual.offset_left = -24
	visual.offset_top = -40
	visual.offset_right = 24
	visual.offset_bottom = 40
	visual.color = Color(0.1, 0.8, 0.2, 1)
	add_child(visual)

	label = Label.new()
	label.text = "EXIT"
	label.position = Vector2(-18, -62)
	label.add_theme_font_size_override("font_size", 14)
	label.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	add_child(label)

func set_real_door(node: Node) -> void:
	real_door_node = node

func _process(_delta: float) -> void:
	if done_moving or moving:
		return
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return
	if global_position.distance_to(players[0].global_position) < trigger_distance:
		moving = true

func _physics_process(delta: float) -> void:
	if not moving or done_moving:
		return
	var step := move_speed * delta
	global_position.x += step
	traveled += step
	if traveled >= move_away_distance:
		done_moving = true
		visible = false
		if real_door_node:
			real_door_node.visible = true
			real_door_node.set_process(true)
			if real_door_node.has_method("enable"):
				real_door_node.enable()
