extends StaticBody2D

@onready var sprite = $"AnimatedSprite2D"
@export var stage = 0
@onready var test_drop = preload("res://Scenes/test_drop.tscn")

@onready var map_node = null
@onready var spawn_node = null
@onready var cells = get_tree().root.get_node("MainScene/Manager").map_cells
@onready var spawn_tiles = get_tree().root.get_node("MainScene/Manager").spawn_cells

func _ready():
	# get map and spawn node
	map_node = get_tree().root.get_node("MainScene/MapHolder").get_child(0)
	spawn_node = get_tree().root.get_node("MainScene/MapHolder").get_child(1)
	sprite.set_frame(stage) 

func _process(delta: float) -> void:
	sprite.set_frame(stage)

func grow():
	if stage <= 2:
		stage += 1
		
	if stage == 3:
		print("drop loot")
		drop()
		stage = 0
	
func drop():
	
	var spawn_tile = Vector2(spawn_tiles[0])
	var new_position = Vector2(spawn_tile.x, spawn_tile.y + 1)
	var local_pos = map_node.map_to_local(new_position)
	var new_plant = test_drop.instantiate()
	new_plant.position = local_pos
	new_plant.position.y = new_plant.position.y - 5
	new_plant.item_name = "Item 1"
	new_plant.stackable = true
	map_node.add_child(new_plant)
	

	
	
func interact():
	grow()
	print(stage)
