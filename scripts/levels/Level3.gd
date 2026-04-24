extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 3 - Patience Required", 390, 40, 22, Color(0.9, 0.4, 0.4, 0.8))
	make_label("Something happens when you get close to the exit.", 300, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(160, 580, 220)
	make_platform(440, 510, 160)
	make_platform(700, 440, 180)
	make_platform(960, 510, 200)

	# Appearing spikes near door - player must approach slowly from platform edge
	# The spike trigger radius means rushing straight kills you
	# Solution: jump from platform 960 onto the high shelf above door
	make_platform(1120, 380, 180)  # High shelf
	make_appearing_spike(1150, 560, 100, 160, 0.2)  # triggers when rushing at door-height
	make_appearing_spike(1200, 560, 60, 130, 0.15)

	# Door is on the high shelf - safe if reached from above
	make_door(1120, 340)
	make_player(100, 630)
