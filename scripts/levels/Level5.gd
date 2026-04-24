extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 5 - The Runaway Door", 390, 40, 22, Color(0.4, 1.0, 0.5, 0.8))
	make_label("Doors can be shy. Look around.", 430, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 200)
	make_platform(440, 510, 160)
	make_platform(700, 440, 180)
	make_platform(960, 510, 200)
	# High platform where real door hides
	make_platform(200, 310, 160)

	# Fake door at obvious right-side location
	var real_door := make_door(200, 270)
	real_door.visible = false
	real_door.set_process(false)
	var fake_door := make_fake_door(1100, 468)
	fake_door.set_real_door(real_door)
	fake_door.trigger_distance = 120.0
	fake_door.move_away_distance = 300.0

	make_player(100, 630)
