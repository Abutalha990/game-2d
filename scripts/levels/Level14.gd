extends "res://scripts/levels/BaseLevel.gd"

func _build_level() -> void:
	make_label("Level 14 - Patience is a Virtue", 350, 40, 22, Color(1.0, 0.4, 0.8, 0.8))
	make_label("The door is dangerous at first. Wait for it to be ready.", 280, 70, 15, Color(0.6, 0.6, 0.7, 0.6))

	make_floor(688)
	make_kill_floor(760)

	make_platform(150, 580, 220)
	make_platform(420, 510, 180)
	make_platform(700, 450, 200)
	make_platform(960, 490, 180)
	make_platform(1100, 530, 200)

	# Door starts red (dangerous), turns green after 3 seconds
	var door := make_door(1180, 488, 3.0)

	# Label hint near door
	var hint := Label.new()
	hint.text = "Wait..."
	hint.position = Vector2(1140, 460)
	hint.add_theme_font_size_override("font_size", 16)
	hint.add_theme_color_override("font_color", Color(1, 0.5, 0.5, 0.9))
	add_child(hint)

	# Spikes to punish impatience (rushing past door area)
	make_spike_strip(1230, 688, 60)

	make_player(100, 630)
