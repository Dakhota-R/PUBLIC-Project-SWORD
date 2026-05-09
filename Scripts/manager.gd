extends Node2D

@export var map_node = null
@export var map_cells = null

@export var spawn_node = null
@export var spawn_cells = null

@onready var plant =preload("res://Scenes/Plant.tscn")

var crops_csv_file = "res://Gamedata/CropData.csv"
var items_csv_file = "res://Gamedata/ItemData.csv"

@export var crops_data_array = []
@export var items_data_array = []

func _ready() -> void:
	add_to_group("Manager")
	crops_data_array = load_csv_as_array(crops_csv_file)
	items_data_array = load_csv_as_array(items_csv_file)
	# get map and spawn node
	# cant gret yet
	var map_holder = get_tree().root.get_node("MainScene/MapHolder")
	print(map_holder)
	#var first_map = load("res://Scenes/Map1.tscn")
	
	map_node = get_tree().root.get_node("MainScene/MapHolder").get_child(0)
	spawn_node = get_tree().root.get_node("MainScene/MapHolder").get_child(1)

	load_tiles(map_node, spawn_node)

func load_tiles(map_node, spawn_node):
	#set map and spawn cells
	map_cells = map_node.get_used_cells()
	spawn_cells = spawn_node.get_used_cells()
	
	for cell in spawn_cells:
		#var data = spawn_node.get_cell_tile_data(cell).get_custom_data("spawn_object")
		print(spawn_cells)
		
	
	#get spawn tile, for now its the only one in array
	var spawn_tile = Vector2(spawn_cells[0])
	var local_pos = map_node.map_to_local(spawn_tile)
	var global_pos = to_global(local_pos)
	var new_plant = plant.instantiate()
	
	#set plant properties
	new_plant.z_index = 1
	new_plant.position = global_pos
	new_plant.position.y = new_plant.position.y - 5
	new_plant.plant_type = "Battery Plant"
	
	# add plant
	map_node.add_child(new_plant)
	
func load_csv_as_array(csv_path : String) -> Array:
	# declare results array
	var _array : Array = []
	
	#open file with READ
	var file = FileAccess.open(csv_path, FileAccess.READ)
	
	#define error results
	if file == null:
		printerr("No CSV found: ", csv_path)
		return _array
	
	#Iterate over csv lines and append || iterates by line
	var keys = []
	while not file.eof_reached():
		var temp_dict = {}
		var line = file.get_line()
		if line != "":
			var temp_array = line.split(",")
			if temp_array[-1] == "header":
				keys = temp_array.slice(0,-1)
			else:
				for i in range(temp_array.size()-1):
					temp_dict[keys[i]] = temp_array[i]
		if temp_dict != {}:
			_array.append(temp_dict)
			
	#close the file
	file.close()	
		
	#return data array
	return _array
