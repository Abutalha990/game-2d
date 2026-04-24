extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 9 - Invisible Force", 400, 40, 22, Color(0.7, 0.4, 1.0, 0.8))
	make_label("Something will push you. Move fast when it starts.", 330, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(400, 510, 180)
	make_platform(620, 560, 120)

	# Spikes on right wall area
	make_spike_strip(1180, 688, 200)  # ground spikes near right wall
	# Right-side vertical kill zone (spike wall)
	var right_kill := Area2D.new()
	var rcol := CollisionShape2D.new()
	var rshape := RectangleShape2D.new()
	rshape.size = Vector2(40, 400)
	rcol.shape = rshape
	right_kill.add_child(rcol)
	right_kill.position = Vector2(1268, 380)
	right_kill.body_entered.connect(func(b): if b.is_in_group("player"): b.kill())
	add_child(right_kill)
	# Visual
	var rvis := ColorRect.new()
	rvis.offset_left = -20
	rvis.offset_top = -200
	rvis.offset_right = 20
	rvis.offset_bottom = 200
	rvis.color = Color(0.9, 0.1, 0.1, 1)
	right_kill.add_child(rvis)

	# Moving wall triggers when player crosses x~700, pushes right
	# Wall starts at x=760 (off to the right), trigger at x=720
	make_moving_wall(760, 400, 32, 400, Vector2(1, 0), 550, 720, 400, 80, 400)

	# Safe path: there are platforms to jump UP to before the wall catches you
	make_platform(820, 400, 180)   # jump up to here before wall pushes past
	make_platform(1000, 350, 200)
	make_platform(1100, 400, 180)

	# Must jump over the wall AND land on the upper platforms before it pushes you off
	make_door(1100, 308)
	make_player(100, 630)
