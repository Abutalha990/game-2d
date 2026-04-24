extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 2 - Unstable Ground", 390, 40, 22, Color(0.9, 0.7, 0.4, 0.8))
	make_label("Some floors are NOT what they seem.", 380, 70, 16, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# Left solid section
	make_platform(160, 560, 220)
	# Gap then falling platform - looks identical to normal floor
	make_falling_platform(440, 560, 160, 0.35)
	# Another gap
	make_platform(680, 490, 160)
	# Another falling - slightly different color hint but still tricky
	make_falling_platform(880, 490, 130, 0.45)
	# Safe platform
	make_platform(1060, 530, 160)
	make_platform(1200, 560, 160)

	# Spikes below falling platforms
	make_spike_strip(440, 688, 160)
	make_spike_strip(880, 688, 130)

	make_door(1200, 640)
	make_player(100, 630)
