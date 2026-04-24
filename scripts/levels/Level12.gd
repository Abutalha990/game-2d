extends "res://scripts/levels/BaseLevel.gd"

# Concept: players rush left→right through the trap and get sent back.
# Solution: take the upper route to the RIGHT side of the map, then
# approach the trap from the RIGHT (moving LEFT) to pass safely.
# The door is on the LEFT side of the trap.

func _build_level() -> void:
	make_label("Level 12 - Wrong Way", 420, 40, 22, Color(0.8, 0.5, 1.0, 0.8))
	make_label("Sometimes you must go the long way around.", 340, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	# === LEFT SECTION (start) ===
	make_platform(150, 580, 200)
	make_platform(380, 510, 160)

	# Teleport trap in the middle - moving right (vel_x > 0) gets you sent back
	# safe_entry_direction = -1.0 → must be moving LEFT to pass safely
	make_teleport_area(620, 440, 60, 300, Vector2(200, 548), -1.0)
	# Visual warning (purple tint already added by make_teleport_area)

	# === RIGHT SECTION (reached by going far right and up) ===
	make_platform(760, 440, 160)
	make_platform(960, 380, 180)
	make_platform(1140, 340, 200)
	# Far right wall jump platform
	make_platform(1200, 420, 100)
	# Bridge back to left, above the trap
	make_platform(900, 310, 200)
	make_platform(700, 350, 200)  # this platform is LEFT of the trap → drop down past trap moving left

	# === DOOR (left of teleport, reachable only moving left through trap) ===
	make_platform(350, 430, 160)
	make_door(350, 388)

	# Hint
	make_label("→ ZAPPED →", 560, 390, 14, Color(1, 0.3, 0.3, 0.8))

	# Spikes to punish teleport victims
	make_spike_strip(200, 688, 60)

	make_player(100, 630)
