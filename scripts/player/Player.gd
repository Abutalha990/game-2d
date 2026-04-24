extends CharacterBody2D

const SPEED := 220.0
const JUMP_VELOCITY := -420.0
const ACCELERATION := 1800.0
const FRICTION := 1600.0
const GRAVITY := 980.0
const MAX_FALL_SPEED := 600.0
const COYOTE_TIME := 0.12
const JUMP_BUFFER_TIME := 0.12
const JUMP_RELEASE_MULTIPLIER := 0.45

var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0
var is_dead: bool = false
var death_timer: float = 0.0
const DEATH_DELAY := 0.6

var high_jump_zone: bool = false
var high_jump_multiplier: float = 1.0

signal died

@onready var sprite: ColorRect = $Sprite
@onready var death_particles: CPUParticles2D = $DeathParticles

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	if is_dead:
		death_timer -= delta
		if death_timer <= 0.0:
			GameManager.die()
			GameManager.load_current_level()
		return

	_apply_gravity(delta)
	_handle_coyote(delta)
	_handle_jump_buffer(delta)
	_handle_movement(delta)
	_handle_jump()
	move_and_slide()
	_check_fell_off()

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y = min(velocity.y + GRAVITY * delta, MAX_FALL_SPEED)

func _handle_coyote(delta: float) -> void:
	if is_on_floor():
		coyote_timer = COYOTE_TIME
	else:
		coyote_timer -= delta

func _handle_jump_buffer(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = JUMP_BUFFER_TIME
	else:
		jump_buffer_timer -= delta

func _handle_movement(delta: float) -> void:
	var dir := 0.0
	if GameManager.controls_reversed:
		if Input.is_action_pressed("move_left"):
			dir += 1.0
		if Input.is_action_pressed("move_right"):
			dir -= 1.0
	else:
		if Input.is_action_pressed("move_left"):
			dir -= 1.0
		if Input.is_action_pressed("move_right"):
			dir += 1.0

	if dir != 0.0:
		velocity.x = move_toward(velocity.x, dir * SPEED, ACCELERATION * delta)
		sprite.scale.x = sign(dir)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)

func _handle_jump() -> void:
	var can_jump := coyote_timer > 0.0
	if jump_buffer_timer > 0.0 and can_jump:
		velocity.y = JUMP_VELOCITY * high_jump_multiplier
		coyote_timer = 0.0
		jump_buffer_timer = 0.0
	if Input.is_action_just_released("jump") and velocity.y < 0.0:
		velocity.y *= JUMP_RELEASE_MULTIPLIER

func _check_fell_off() -> void:
	if global_position.y > 800:
		kill()

func kill() -> void:
	if is_dead:
		return
	is_dead = true
	death_timer = DEATH_DELAY
	emit_signal("died")
	if death_particles:
		death_particles.emitting = true
	sprite.color = Color(1, 0.2, 0.2, 1)
	_shake_camera()

func _shake_camera() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam and cam.has_method("shake"):
		cam.shake(8.0, 0.3)

func set_high_jump(multiplier: float) -> void:
	high_jump_multiplier = multiplier

func _input(event: InputEvent) -> void:
	if is_dead:
		return
	if event.is_action_pressed("restart"):
		GameManager.die()
		GameManager.load_current_level()
	if event.is_action_pressed("pause"):
		GameManager.toggle_pause()
