extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 7 - Watch Your Head", 390, 40, 22, Color(1.0, 1.0, 0.3, 0.8))
	make_label("The yellow zone changes how high you jump.", 360, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(420, 510, 160)

	# High-jump zone - jumping here sends you into ceiling spikes
	make_gravity_zone(680, 400, 300, 400, 1.9)
	# Ceiling spikes in that zone
	make_ceiling_spikes(680, 200, 300)
	# Low ceiling to navigate under
	make_platform(550, 340, 32, 200, Color(0.2, 0.2, 0.35, 1))  # left wall of zone
	make_platform(810, 340, 32, 200, Color(0.2, 0.2, 0.35, 1))  # right wall of zone
	# Platforms inside zone - must do small hops
	make_platform(600, 560, 90)
	make_platform(720, 500, 90)
	make_platform(790, 540, 80)

	# After zone: normal
	make_platform(920, 540, 160)
	make_platform(1100, 490, 180)
	make_platform(1180, 530, 180)

	make_door(1200, 490)
	make_player(100, 630)
