extends "res://scripts/levels/BaseLevel.gd"

var traps_triggered: bool = false

func _build_level() -> void:
	make_label("Level 13 - Don't Listen to Signs", 350, 40, 22, Color(1.0, 0.7, 0.3, 0.8))
	make_label("Sometimes the right move is to do nothing.", 360, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(420, 510, 180)
	make_platform(680, 450, 200)

	# Button area - DO NOT PRESS
	var btn := make_button(840, 620, "PRESS ME!")
	# Pressing activates spikes above the door
	var trap_spike1 := make_appearing_spike(1100, 600, 80, 99999, 0.1)
	var trap_spike2 := make_appearing_spike(1150, 450, 80, 99999, 0.15)
	trap_spike1.triggered = false
	trap_spike2.triggered = false

	btn.body_entered.connect(func(body):
		if body.is_in_group("player") and not traps_triggered:
			traps_triggered = true
			# Force spikes to appear
			trap_spike1.triggered = true
			trap_spike1.delay_timer = 0.1
			trap_spike2.triggered = true
			trap_spike2.delay_timer = 0.15
			var cam := get_viewport().get_camera_2d()
			if cam and cam.has_method("shake"):
				cam.shake(10.0, 0.5)
	)

	# The door is reachable by walking past the button (not pressing it)
	make_platform(980, 490, 180)
	make_platform(1100, 530, 180)
	make_door(1180, 488)

	make_player(100, 630)
