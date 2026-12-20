
extends Node2D

@export var knight_scene: PackedScene

@onready var path_drawer = $PathDrawer
@onready var tile_map: TileMapLayer = $Layer1

@export var cannon_scene: PackedScene
@export var cannon_count: int = 3

var knight_instance: CharacterBody2D


func _ready():
	path_drawer.path_completed.connect(_on_path_completed)
	
	spawn_cannons()

func spawn_cannons():
	# Get all occupied tiles on the map
	var available_tiles = tile_map.get_used_cells()
	
	# Shuffle the tiles to randomise their order
	available_tiles.shuffle()
	
	# Make sure there are enough tiles
	var amount = min(cannon_count, available_tiles.size())
	
	for i in range(amount):
		var cannon = cannon_scene.instantiate()
		
		# Find the centre of the selected tile
		var spawn_position = tile_map.to_global(
			tile_map.map_to_local(available_tiles[i])
		)
		
		# Place cannon in the game
		add_child(cannon)
		cannon.global_position = spawn_position


func _on_path_completed(path: Array[Vector2i]):
	# Make sure the path is valid
	if path.size() < 2:
		return

	# Remove an existing enemy, if there is one
	if is_instance_valid(knight_instance):
		knight_instance.queue_free()

	# Create a new enemy
	knight_instance = knight_scene.instantiate()
	knight_instance.add_to_group("player")

	# Give enemy access to the tile map
	knight_instance.tile_map = tile_map

	# Add enemy to the game scene
	add_child(knight_instance)

	# Find the world position of the first tile
	var starting_position = tile_map.to_global(
		tile_map.map_to_local(path[0])
	)

	# Place enemy at the beginning of the path
	knight_instance.global_position = starting_position

	# Tell enemy to follow the path
	knight_instance.follow_path(path)
