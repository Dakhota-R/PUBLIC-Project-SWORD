extends Node2D

@export var map_node = null
@export var map_cells = null

@export var spawn_node = null
@export var spawn_cells = null

@onready var plant =preload("res://Scenes/Plant.tscn")

func _ready() -> void:
	# get map and spawn node
	map_node = get_tree().root.get_node("MainScene/MapHolder").get_child(0)
	spawn_node = get_tree().root.get_node("MainScene/MapHolder").get_child(1)

	load_tiles(map_node, spawn_node)

func load_tiles(map_node, spawn_node):
	
	#set map and spawn cells
	map_cells = map_node.get_used_cells()
	spawn_cells = spawn_node.get_used_cells()
	
	#get spawn tile, for now its the only one in array
	var spawn_tile = Vector2(spawn_cells[0])
	var local_pos = map_node.map_to_local(spawn_tile)
	var global_pos = to_global(local_pos)
	print(global_pos)
	var new_plant = plant.instantiate()
	map_node.add_child(new_plant)
	new_plant.position = global_pos
	new_plant.position.y = new_plant.position.y - 5
	
