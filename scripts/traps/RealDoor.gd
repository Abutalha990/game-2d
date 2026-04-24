extends Node2D
class_name RealDoor

@export var require_wait_time: float = 0.0

var wait_timer: float = 0.0
var player_inside: bool = false
var ready_to_advance: bool = false
var enabled: bool = true

var visual: ColorRect
var area: Area2D

func _ready() -> void:
	visual = ColorRect.new()
	visual.offset_left = -24
	visual.offset_top = -40
	visual.offset_right = 24
	visual.offset_bottom = 40
	visual.color = Color(0.1, 0.9, 0.2, 1)
	add_child(visual)

	var lbl := Label.new()
	lbl.text = "EXIT"
	lbl.position = Vector2(-18, -62)
	lbl.add_theme_font_size_override("font_size", 14)
	lbl.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	add_child(lbl)

	area = Area2D.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(48, 80)
	col.shape = shape
	area.add_child(col)
	add_child(area)
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

	if require_wait_time > 0.0:
		ready_to_advance = false
		wait_timer = require_wait_time
		visual.color = Color(1.0, 0.1, 0.1, 1.0)
	else:
		ready_to_advance = true

func enable() -> void:
	enabled = true
	area.monitoring = true

func _on_body_entered(body: Node) -> void:
	if not enabled or not visible:
		return
	if body.is_in_group("player"):
		if ready_to_advance:
			GameManager.next_level()
		else:
			player_inside = true

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_inside = false

func _process(delta: float) -> void:
	if not ready_to_advance and require_wait_time > 0.0:
		wait_timer -= delta
		var t := clampf(wait_timer / require_wait_time, 0.0, 1.0)
		visual.color = Color(1.0, 0.1 + (1.0 - t) * 0.7, 0.1, 1.0)
		if wait_timer <= 0.0:
			ready_to_advance = true
			visual.color = Color(0.1, 0.9, 0.2, 1.0)
			if player_inside:
				GameManager.next_level()
