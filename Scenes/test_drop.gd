extends StaticBody2D

@onready var player = get_tree().root.get_node("MainScene/Player")

@onready var item_name : String;
@onready var stackable : bool;
@onready var stack_size : int;

func _ready():
	pass

func create_item_dict():
	var item_dict = {
		"item_name":item_name,
		"stackable":stackable,
		"max_stack": 1 if !"stackable" else 3,
		"stacksize": 1
	}
	return item_dict
	
func check_player_inventory(new_item: Dictionary):
	if !player.inventory:
		return false
	#check if item in inventory
	for inventory_item in player.inventory:
		if inventory_item["item_name"] == new_item["item_name"]:
			return inventory_item
		else:
			print('item not found')
			return false
			
func add_to_inventory(found_item, new_item):
	if !found_item:
		player.inventory.append(new_item)
		self.queue_free()
	elif !new_item["stackable"]:
		player.inventory.append(new_item)
		self.queue_free()
		
	# need to figure out how to increase stack size of item in player inventory
	# currently this code does not work
	elif found_item["stacksize"] < 3:
		found_item["stacksize"] += 1
		self.queue_free()
	else:
		print('no room')
			

func interact():
	var new_item = create_item_dict()
	var item_found = check_player_inventory(new_item)
	add_to_inventory(item_found, new_item)
