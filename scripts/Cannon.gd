extends Node2D

@export var damage: int = 10
@export var fire_interval: float = 1.0

var target: CharacterBody2D

@onready var detection_area: Area2D = $Area2D
@onready var fire_timer: Timer = $Timer

@onready var detection_radius = $DetectionRadius
@onready var collision_shape = $Area2D/CollisionShape2D


func _ready():
	# Get the radius of the detection circle
	var radius = collision_shape.shape.radius
	
	# Generate a circular polygon
	var points = PackedVector2Array()
	
	for i in range(64):
		var angle = i * TAU / 64
		points.append(Vector2(cos(angle), sin(angle)) * radius)
		
	detection_radius.polygon = points
	# Make the circle transparent
	detection_radius.color = Color(1, 0, 0, 0.2)
	detection_radius.z_index = 2
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)
	fire_timer.wait_time = fire_interval


func _on_body_entered(body):
	if body.is_in_group("player"):
		target = body
		_damage_knight()
		fire_timer.start()


func _on_body_exited(body):
	if body == target:
		target = null
		fire_timer.stop()


func _on_timer_timeout():
	_damage_knight()


func _damage_knight():
	if is_instance_valid(target):
		target.take_damage(damage)
