extends CharacterBody2D

@export var move_speed: float = 150.0
@export var max_health: int = 100

var health: int = 100
var current_path: Array[Vector2i] = []
var is_moving := false
var tile_map: TileMapLayer

func take_damage(amount: int):
	health -= amount
	print("Knight health: ", health)
	
	if health <= 0:
		die()


func die():
	print("Knight has died!")
	queue_free()


func follow_path(path: Array[Vector2i]):
	if is_moving:
		return

	if path.is_empty():
		return

	current_path = path.duplicate()
	is_moving = true

	for tile in current_path:
		var target_position = tile_map.to_global(
			tile_map.map_to_local(tile)
		)

		var tween = create_tween()

		var distance = global_position.distance_to(target_position)
		var duration = distance / move_speed

		tween.tween_property(
			self,
			"global_position",
			target_position,
			duration
		)

		await tween.finished

	is_moving = false
