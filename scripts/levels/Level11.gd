extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 11 - Hidden Wall", 410, 40, 22, Color(0.6, 1.0, 0.8, 0.8))
	make_label("Something will block you mid-air. Find the real path.", 310, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# Start platforms
	make_platform(150, 580, 220)
	make_platform(380, 500, 160)

	# Gap with spikes - obvious jump goes up to platform (560, 430) but invisible block stops it
	make_spike_strip(520, 688, 180)

	# Invisible block mid-air - appears when player jumps below it
	# Player jumps from x~460 (right edge of 380 platform) toward platform at 640
	# Block at x=560 appears and stops them
	make_invisible_block(560, 390, 100, 40)

	# Fake "obvious" landing platform that's actually too high (unreachable once blocked)
	make_platform(680, 430, 160)

	# REAL path: low ledge to hop through the spike strip safely
	make_platform(490, 650, 60)    # tiny gap platform in spike section (no spikes here)
	make_platform(580, 620, 60)
	make_platform(680, 570, 120)
	make_platform(840, 510, 160)
	make_platform(1020, 460, 180)
	make_platform(1180, 500, 180)

	make_door(1180, 458)
	make_player(100, 630)
