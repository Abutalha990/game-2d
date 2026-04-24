extends "res://scripts/levels/BaseLevel.gd"

# DisappearingPlatform vanishes when player jumps TOWARD it (upward velocity).
# Solution: approach from the lower left, don't jump, walk onto it after taking lower route.
# Actual solution: there's a solid lower path around, the disappearing plat is a trap for jumpers.

func _build_level() -> void:
	make_label("Level 4 - Now You See It", 390, 40, 22, Color(0.4, 0.8, 0.9, 0.8))
	make_label("Not every platform can be trusted.", 420, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# Solid start
	make_platform(150, 580, 220)

	# The obvious route: jump to disappearing platform (it vanishes mid-jump)
	make_disappearing_platform(480, 470, 150)

	# Spikes under obvious path
	make_spike_strip(480, 688, 200)

	# Hidden lower path: narrow ledge just above floor
	make_platform(440, 650, 80)   # tiny ledge in spike gap safe zone
	make_platform(560, 640, 80)
	make_platform(680, 580, 160)

	# After lower path
	make_platform(860, 510, 180)
	make_platform(1060, 440, 180)
	make_platform(1160, 480, 200)

	make_door(1180, 438)
	make_player(100, 630)
