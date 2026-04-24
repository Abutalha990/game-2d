extends "res://scripts/levels/BaseLevel.gd"

var traps_triggered := false

func _build_level() -> void:
	make_label("Level 15 - The Final Door", 390, 40, 22, Color(1.0, 0.3, 0.3, 0.9))
	make_label("Everything you learned. All at once.", 410, 70, 15, Color(0.8, 0.5, 0.5, 0.7))

	make_floor(688)
	make_kill_floor(760)

	# === SECTION 1: Normal start with falling floor ===
	make_platform(150, 580, 200)
	make_falling_platform(380, 530, 130, 0.3)  # collapses fast
	make_spike_strip(380, 688, 130)
	make_platform(530, 560, 120)

	# === SECTION 2: Reverse control zone ===
	make_reverse_zone(720, 400, 340, 400)
	make_platform(640, 490, 100)
	make_platform(750, 540, 100)
	make_platform(860, 480, 100)
	make_platform(950, 530, 100)
	make_spike_strip(680, 688, 340)

	# === SECTION 3: High jump zone with ceiling spikes ===
	make_gravity_zone(1080, 380, 280, 300, 1.8)
	make_ceiling_spikes(1080, 220, 280)
	make_platform(1020, 450, 100)
	make_platform(1120, 490, 100)
	make_platform(1200, 450, 100)

	# === SECTION 4: High platform - fake + real door ===
	make_platform(300, 280, 200)
	make_platform(550, 220, 180)

	# Fake door in obvious easy position
	var real_door := make_door(550, 178, 2.0)  # wait door - dangerous for 2s
	real_door.visible = false
	real_door.set_process(false)
	var fake_door := make_fake_door(1160, 308)
	fake_door.set_real_door(real_door)
	fake_door.trigger_distance = 100.0

	# Appearing spikes near fake door
	make_appearing_spike(1120, 380, 80, 150, 0.2)

	# Button that spawns more traps (ignore it)
	var btn := make_button(800, 260, "PRESS ME!")
	var extra_spike := make_appearing_spike(750, 180, 120, 99999, 0.1)
	extra_spike.triggered = false
	btn.body_entered.connect(func(b):
		if b.is_in_group("player") and not traps_triggered:
			traps_triggered = true
			extra_spike.triggered = true
			extra_spike.delay_timer = 0.1
	)

	# Invisible block blocking the path to fake door (forces lower route to real door)
	make_invisible_block(950, 310, 60, 100)

	make_player(100, 630)
