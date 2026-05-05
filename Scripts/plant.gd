extends StaticBody2D

@onready var sprite = $"AnimatedSprite2D"
@export var stage = 0
@onready var test_drop = preload("res://Scenes/test_drop.tscn")

@onready var map_node = null
@onready var spawn_node = null
@onready var cells = get_tree().root.get_node("MainScene/Manager").map_cells
@onready var spawn_tiles = get_tree().root.get_node("MainScene/Manager").spawn_cells

var max_stage = 0
var plant_type = ""

func _ready():
	# get map and spawn node
	map_node = get_tree().root.get_node("MainScene/MapHolder").get_child(0)
	spawn_node = get_tree().root.get_node("MainScene/MapHolder").get_child(1) 
	sprite.play(plant_type)
	max_stage = sprite.sprite_frames.get_frame_count(plant_type)

func _process(_delta: float) -> void:
	
	sprite.set_frame(stage)

func grow():
	if stage < max_stage: 
		stage += 1
		
	if stage == max_stage:
		print("drop loot")
		drop()
		stage = 0
	
func drop():
	var spawn_tile = Vector2(spawn_tiles[0])
	var new_position = Vector2(spawn_tile.x, spawn_tile.y + 1)
	var local_pos = map_node.map_to_local(new_position)
	var new_item = test_drop.instantiate()
	new_item.position = local_pos
	new_item.position.y = new_item.position.y - 5
	new_item.item_name = "Item 1"
	new_item.stackable = true
	new_item.z_index = 1
	new_item.id = 0
	new_item.slot = 4
	map_node.add_child(new_item)
	

	
	
func interact():
	grow()
	#print(stage)
