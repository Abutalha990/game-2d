extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 6 - Flip Zone", 430, 40, 22, Color(1.0, 0.5, 0.5, 0.8))
	make_label("The red zone reverses your controls.", 390, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# Section 1: normal
	make_platform(150, 580, 220)
	make_platform(400, 510, 160)

	# Spike pit before flip zone
	make_spike_strip(580, 688, 100)

	# Flip zone in the middle
	make_reverse_zone(700, 400, 360, 400)
	# Platforms inside flip zone
	make_platform(620, 570, 100)
	make_platform(720, 490, 120)
	make_platform(820, 540, 100)
	make_platform(920, 480, 100)

	# Normal section after
	make_platform(1050, 540, 160)
	make_platform(1180, 580, 160)

	# Spikes at exit of flip zone if player exits wrong
	make_spike_strip(1000, 688, 60)

	make_door(1200, 540)
	make_player(100, 630)
