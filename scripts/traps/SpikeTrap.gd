extends Node2D
class_name SpikeTrap

@export var point_up: bool = true

@onready var kill_zone: Area2D = $KillZone

func _ready() -> void:
	if not point_up:
		rotation_degrees = 180.0
