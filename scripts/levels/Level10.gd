extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 10 - Moving Trouble", 400, 40, 22, Color(0.5, 0.8, 1.0, 0.8))
	make_label("A platform that moves when you land. Jump quickly.", 330, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(400, 510, 180)

	# Spikes at the right of the moving platform destination
	make_spike_strip(900, 688, 200)

	# Moving platform - when landed, moves right into spikes
	# Solution: jump OFF quickly before it reaches the spikes, onto the ledge above
	var mp := make_moving_platform(650, 490, 140, 280, 120, true, true)
	# Override colors to look slightly suspicious (player learns)

	# Upper ledge to jump to
	make_platform(860, 380, 180)
	make_platform(1020, 420, 180)
	make_platform(1180, 470, 180)

	# More spikes to punish late jumpers
	make_spike_strip(720, 688, 80)

	make_door(1180, 428)
	make_player(100, 630)
