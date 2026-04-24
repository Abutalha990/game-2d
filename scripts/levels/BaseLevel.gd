extends Node2D

const PLAYER_SCENE := preload("res://scenes/player/Player.tscn")
const HUD_SCENE := preload("res://scenes/ui/HUD.tscn")

const FLOOR_COLOR := Color(0.30, 0.32, 0.40, 1)
const PLATFORM_COLOR := Color(0.40, 0.45, 0.55, 1)
const WALL_COLOR := Color(0.25, 0.27, 0.35, 1)
const SPIKE_COLOR := Color(0.95, 0.15, 0.15, 1)
const BG_COLOR := Color(0.07, 0.07, 0.14, 1)
const DANGER_COLOR := Color(1.0, 0.3, 0.1, 1)
const SAFE_COLOR := Color(0.2, 0.7, 0.3, 1)

var player: CharacterBody2D = null

func _ready() -> void:
	GameManager.controls_reversed = false
	_add_background()
	_add_boundary_walls()
	_build_level()
	_add_hud()

func _build_level() -> void:
	pass  # override in each level

# ── Structural helpers ──────────────────────────────────────────────────────

func _add_background() -> void:
	var bg := ColorRect.new()
	bg.z_index = -10
	bg.offset_left = 0
	bg.offset_top = 0
	bg.offset_right = 1280
	bg.offset_bottom = 720
	bg.color = BG_COLOR
	add_child(bg)

func _add_boundary_walls() -> void:
	_make_static_rect(640, 720, 1280, 32, FLOOR_COLOR, "DeathFloor", true)  # hidden kill floor backup
	_make_static_rect(-16, 360, 32, 720, WALL_COLOR)
	_make_static_rect(1296, 360, 32, 720, WALL_COLOR)

func make_floor(y: float = 688.0) -> void:
	_make_static_rect(640, y, 1280, 32, FLOOR_COLOR)

func make_platform(x: float, y: float, w: float, h: float = 24.0, color: Color = PLATFORM_COLOR) -> StaticBody2D:
	return _make_static_rect(x, y, w, h, color)

func make_kill_floor(y: float = 750.0) -> void:
	var a := Area2D.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(1280, 32)
	col.shape = shape
	a.add_child(col)
	a.position = Vector2(640, y)
	a.body_entered.connect(func(b): if b.is_in_group("player"): b.kill())
	add_child(a)

func make_spike_strip(x: float, y: float, w: float, facing_up: bool = true) -> void:
	# Visual triangles
	var poly := Polygon2D.new()
	var half := w / 2.0
	var count := int(w / 20)
	var pts := PackedVector2Array()
	for i in range(count):
		var sx := -half + i * 20.0
		if facing_up:
			pts.append(Vector2(sx, 0))
			pts.append(Vector2(sx + 10, -16))
			pts.append(Vector2(sx + 20, 0))
		else:
			pts.append(Vector2(sx, 0))
			pts.append(Vector2(sx + 10, 16))
			pts.append(Vector2(sx + 20, 0))
	poly.polygon = pts
	poly.color = SPIKE_COLOR
	poly.position = Vector2(x, y)
	add_child(poly)
	# Kill zone
	var area := Area2D.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, 20)
	col.shape = shape
	col.position = Vector2(0, -8 if facing_up else 8)
	area.add_child(col)
	area.position = Vector2(x, y)
	area.body_entered.connect(func(b): if b.is_in_group("player"): b.kill())
	add_child(area)

func make_ceiling_spikes(x: float, y: float, w: float) -> void:
	make_spike_strip(x, y, w, false)

func make_player(x: float, y: float) -> CharacterBody2D:
	player = PLAYER_SCENE.instantiate()
	player.position = Vector2(x, y)
	add_child(player)
	return player

func make_door(x: float, y: float, wait_time: float = 0.0) -> RealDoor:
	var door := RealDoor.new()
	door.position = Vector2(x, y)
	door.require_wait_time = wait_time
	add_child(door)
	return door

func make_fake_door(x: float, y: float) -> FakeDoor:
	var door := FakeDoor.new()
	door.position = Vector2(x, y)
	add_child(door)
	return door

func make_label(text: String, x: float, y: float, size: int = 18, color: Color = Color(0.9, 0.9, 0.9, 0.8)) -> Label:
	var lbl := Label.new()
	lbl.text = text
	lbl.position = Vector2(x, y)
	lbl.add_theme_font_size_override("font_size", size)
	lbl.add_theme_color_override("font_color", color)
	add_child(lbl)
	return lbl

func make_falling_platform(x: float, y: float, w: float = 140.0, fall_delay: float = 0.5) -> FallingPlatform:
	var plat := FallingPlatform.new()
	plat.position = Vector2(x, y)
	plat.fall_delay = fall_delay
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, 24)
	col.shape = shape
	plat.add_child(col)
	var vis := ColorRect.new()
	vis.name = "Visual"
	vis.offset_left = -w / 2
	vis.offset_top = -12
	vis.offset_right = w / 2
	vis.offset_bottom = 12
	vis.color = Color(0.9, 0.6, 0.1, 1)
	plat.add_child(vis)
	# touch trigger
	var area := Area2D.new()
	var acol := CollisionShape2D.new()
	var ashape := RectangleShape2D.new()
	ashape.size = Vector2(w, 10)
	acol.shape = ashape
	acol.position = Vector2(0, -17)
	area.add_child(acol)
	area.body_entered.connect(func(b): if b.is_in_group("player"): plat.trigger())
	plat.add_child(area)
	add_child(plat)
	return plat

func make_moving_platform(x: float, y: float, w: float, dist: float, speed: float, horizontal: bool = true, act_on_land: bool = false) -> MovingPlatform:
	var plat := MovingPlatform.new()
	plat.position = Vector2(x, y)
	plat.move_distance = dist
	plat.move_speed = speed
	plat.move_horizontal = horizontal
	plat.activate_on_land = act_on_land
	if act_on_land:
		plat.active = false
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, 24)
	col.shape = shape
	plat.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -12
	vis.offset_right = w / 2
	vis.offset_bottom = 12
	vis.color = Color(0.5, 0.4, 0.8, 1)
	plat.add_child(vis)
	if act_on_land:
		var area := Area2D.new()
		var acol := CollisionShape2D.new()
		var ashape := RectangleShape2D.new()
		ashape.size = Vector2(w, 10)
		acol.shape = ashape
		acol.position = Vector2(0, -17)
		area.add_child(acol)
		area.body_entered.connect(func(b): if b.is_in_group("player"): plat.activate())
		plat.add_child(area)
	add_child(plat)
	return plat

func make_reverse_zone(x: float, y: float, w: float, h: float) -> ReverseControlZone:
	var zone := ReverseControlZone.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	zone.add_child(col)
	zone.position = Vector2(x, y)
	# Visual tint overlay
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -h / 2
	vis.offset_right = w / 2
	vis.offset_bottom = h / 2
	vis.color = Color(1, 0, 0, 0.08)
	vis.mouse_filter = Control.MOUSE_FILTER_IGNORE
	zone.add_child(vis)
	add_child(zone)
	return zone

func make_gravity_zone(x: float, y: float, w: float, h: float, multiplier: float = 1.8) -> GravityZone:
	var zone := GravityZone.new()
	zone.jump_multiplier = multiplier
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	zone.add_child(col)
	zone.position = Vector2(x, y)
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -h / 2
	vis.offset_right = w / 2
	vis.offset_bottom = h / 2
	vis.color = Color(1, 1, 0, 0.07)
	vis.mouse_filter = Control.MOUSE_FILTER_IGNORE
	zone.add_child(vis)
	add_child(zone)
	return zone

func make_appearing_spike(x: float, y: float, w: float = 60.0, trigger_dist: float = 180.0, delay: float = 0.3) -> AppearingSpike:
	var spike := AppearingSpike.new()
	spike.position = Vector2(x, y)
	spike.trigger_distance = trigger_dist
	spike.delay = delay

	var poly := Polygon2D.new()
	poly.name = "Visual"
	var half := w / 2.0
	var count := int(w / 20)
	var pts := PackedVector2Array()
	for i in range(count):
		var sx := -half + i * 20.0
		pts.append(Vector2(sx, 0))
		pts.append(Vector2(sx + 10, -16))
		pts.append(Vector2(sx + 20, 0))
	poly.polygon = pts
	poly.color = SPIKE_COLOR
	poly.visible = false   # hidden until triggered
	spike.add_child(poly)

	var area := Area2D.new()
	area.name = "KillZone"
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, 20)
	col.shape = shape
	col.position = Vector2(0, -8)
	area.add_child(col)
	area.monitoring = false
	area.body_entered.connect(func(b): if b.is_in_group("player") and spike.visible_spike: b.kill())
	spike.add_child(area)
	add_child(spike)
	return spike

func make_trigger_area(x: float, y: float, w: float, h: float) -> TriggerArea:
	var trig := TriggerArea.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	trig.add_child(col)
	trig.position = Vector2(x, y)
	add_child(trig)
	return trig

func make_button(x: float, y: float, label_text: String = "PRESS ME") -> Area2D:
	var btn := Area2D.new()
	btn.position = Vector2(x, y)
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(80, 30)
	col.shape = shape
	btn.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -40
	vis.offset_top = -15
	vis.offset_right = 40
	vis.offset_bottom = 15
	vis.color = Color(0.8, 0.7, 0.1, 1)
	btn.add_child(vis)
	var lbl := Label.new()
	lbl.text = label_text
	lbl.position = Vector2(-38, -30)
	lbl.add_theme_font_size_override("font_size", 13)
	lbl.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	btn.add_child(lbl)
	add_child(btn)
	return btn

func make_teleport_area(x: float, y: float, w: float, h: float, tp_to: Vector2, safe_dir: float) -> TeleportTrap:
	var trap := TeleportTrap.new()
	trap.position = Vector2(x, y)
	trap.teleport_to = tp_to
	trap.safe_entry_direction = safe_dir
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	trap.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -h / 2
	vis.offset_right = w / 2
	vis.offset_bottom = h / 2
	vis.color = Color(0.5, 0, 0.8, 0.25)
	vis.mouse_filter = Control.MOUSE_FILTER_IGNORE
	trap.add_child(vis)
	add_child(trap)
	return trap

func make_invisible_block(x: float, y: float, w: float = 80.0, h: float = 32.0) -> InvisibleBlockTrap:
	var block := InvisibleBlockTrap.new()
	block.position = Vector2(x, y)
	block.appear_on_jump = true
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	block.add_child(col)
	add_child(block)
	return block

func make_moving_wall(x: float, y: float, w: float, h: float, push_dir: Vector2, dist: float, trigger_x: float, trigger_y: float, trigger_w: float, trigger_h: float) -> MovingWall:
	var wall := MovingWall.new()
	wall.position = Vector2(x, y)
	wall.push_direction = push_dir
	wall.push_distance = dist
	wall.push_speed = 260.0
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	wall.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -h / 2
	vis.offset_right = w / 2
	vis.offset_bottom = h / 2
	vis.color = Color(0.7, 0.3, 0.1, 1)
	wall.add_child(vis)
	add_child(wall)

	# Trigger is a separate standalone Area2D so it doesn't move with the wall
	var trigger := Area2D.new()
	var tcol := CollisionShape2D.new()
	var tshape := RectangleShape2D.new()
	tshape.size = Vector2(trigger_w, trigger_h)
	tcol.shape = tshape
	trigger.add_child(tcol)
	trigger.position = Vector2(trigger_x, trigger_y)
	trigger.body_entered.connect(func(b): wall._on_trigger(b))
	add_child(trigger)
	return wall

func make_disappearing_platform(x: float, y: float, w: float = 140.0) -> DisappearingPlatform:
	var plat := DisappearingPlatform.new()
	plat.position = Vector2(x, y)
	plat.trigger_distance = 240.0
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, 24)
	col.shape = shape
	plat.add_child(col)
	var vis := ColorRect.new()
	vis.name = "Visual"
	vis.offset_left = -w / 2
	vis.offset_top = -12
	vis.offset_right = w / 2
	vis.offset_bottom = 12
	vis.color = Color(0.2, 0.8, 0.9, 1)
	plat.add_child(vis)
	add_child(plat)
	return plat

func make_coin_bait(x: float, y: float) -> Area2D:
	var coin := Area2D.new()
	coin.position = Vector2(x, y)
	var col := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 12.0
	col.shape = shape
	coin.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -10
	vis.offset_top = -10
	vis.offset_right = 10
	vis.offset_bottom = 10
	vis.color = Color(1, 0.9, 0.1, 1)
	coin.add_child(vis)
	var lbl := Label.new()
	lbl.text = "★"
	lbl.position = Vector2(-8, -14)
	lbl.add_theme_font_size_override("font_size", 18)
	lbl.add_theme_color_override("font_color", Color(1, 0.9, 0, 1))
	coin.add_child(lbl)
	add_child(coin)
	return coin

# ── Private helpers ─────────────────────────────────────────────────────────

func _make_static_rect(cx: float, cy: float, w: float, h: float, color: Color, nname: String = "", _kill: bool = false) -> StaticBody2D:
	var body := StaticBody2D.new()
	if nname != "":
		body.name = nname
	body.position = Vector2(cx, cy)
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	col.shape = shape
	body.add_child(col)
	var vis := ColorRect.new()
	vis.offset_left = -w / 2
	vis.offset_top = -h / 2
	vis.offset_right = w / 2
	vis.offset_bottom = h / 2
	vis.color = color
	body.add_child(vis)
	add_child(body)
	return body

func _add_hud() -> void:
	var hud := HUD_SCENE.instantiate()
	add_child(hud)
