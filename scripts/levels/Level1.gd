extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 1 - Learn the Ropes", 390, 40, 22, Color(0.8, 0.8, 0.9, 0.7))
	make_label("Reach the green door.", 470, 70, 16, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# Starting section
	make_platform(160, 560, 200)
	make_platform(400, 490, 160)
	# Spike pit in ground
	make_spike_strip(600, 688, 120)
	# Safe jump around
	make_platform(640, 560, 100)
	make_platform(820, 600, 180)
	make_platform(1050, 540, 200)

	make_door(1160, 640)
	make_player(100, 630)
