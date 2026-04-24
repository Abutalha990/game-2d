extends "res://scripts/levels/BaseLevel.gd"

var spikes_dropped: bool = false
var spike_bodies: Array = []

func _build_level() -> void:
	make_label("Level 8 - Shiny Things", 420, 40, 22, Color(1.0, 0.9, 0.2, 0.8))
	make_label("Don't touch everything that glitters.", 390, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(420, 510, 160)
	make_platform(640, 450, 200)

	# Bait coins above - triggering them drops ceiling spikes
	# Store spike positions for the trigger callback
	var spike_y_positions := [250.0, 250.0, 250.0]
	var spike_x_positions := [500.0, 640.0, 780.0]
	var spike_nodes: Array[Node2D] = []

	for i in range(3):
		var spike_node := Node2D.new()
		spike_node.position = Vector2(spike_x_positions[i], spike_y_positions[i])
		spike_node.visible = false
		var kill_area := Area2D.new()
		var col := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = Vector2(60, 20)
		col.shape = shape
		kill_area.add_child(col)
		kill_area.body_entered.connect(func(b): if b.is_in_group("player"): b.kill())
		spike_node.add_child(kill_area)
		var poly := Polygon2D.new()
		var pts := PackedVector2Array()
		var count := 3
		for j in range(count):
			var sx := -30.0 + j * 20.0
			pts.append(Vector2(sx, 0))
			pts.append(Vector2(sx + 10, 16))
			pts.append(Vector2(sx + 20, 0))
		poly.polygon = pts
		poly.color = Color(0.95, 0.15, 0.15, 1)
		spike_node.add_child(poly)
		spike_nodes.append(spike_node)
		add_child(spike_node)

	# Coin bait
	var coin := make_coin_bait(640, 340)
	coin.body_entered.connect(func(b):
		if b.is_in_group("player") and not spikes_dropped:
			spikes_dropped = true
			for sn in spike_nodes:
				sn.visible = true
			var cam := get_viewport().get_camera_2d()
			if cam and cam.has_method("shake"):
				cam.shake(8.0, 0.4)
	)

	make_platform(900, 510, 160)
	make_platform(1080, 460, 180)
	make_platform(1200, 500, 160)

	make_door(1200, 458)
	make_player(100, 630)
