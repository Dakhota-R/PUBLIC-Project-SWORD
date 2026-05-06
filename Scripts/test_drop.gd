extends StaticBody2D

@onready var player = get_tree().get_first_node_in_group("Player")
@onready var inventory_slots = get_tree().get_nodes_in_group("InventorySlots")
@onready var inventory_group = get_tree().get_nodes_in_group("Inventory")

@onready var item_name : String;
@onready var stackable : bool;
@onready var stack_size : int;
@onready var slot : int; 
@onready var id : int;
@onready var sprite_path : String;

func _ready():
	pass

func create_item_dict():
	var item_dict = {
		"item_name":item_name,
		"stackable":stackable,
		"max_stack": 1 if !"stackable" else 3,
		"stacksize": 1,
		"slot": slot,
		"id": id,
		"sprite_path": sprite_path
	}
	return item_dict
	
func check_player_inventory(new_item: Dictionary):
	var found_items = []
	if !player.inventory:
		return false
	for inventory_item in player.inventory:
		if (inventory_item["item_name"] == new_item["item_name"]):
			found_items.append(inventory_item)
		else:
			return false
	
	for i in found_items.size():
		var item = found_items[i]
		if item.stacksize < item.max_stack:
			return item
		else:
			if i < found_items.size():
				continue
			else:	
				return false
	
func update_inventory():
	for slot in inventory_slots:
		slot.set_inventory_slot()
			
func add_to_inventory(found_item, new_item):
	if len(player.inventory) < 15:
		if found_item:
			if !found_item["stackable"] || found_item["stacksize"] == found_item["max_stack"]:
				var new_index = player.inventory.size()
				new_item["slot"] = new_index
				player.inventory.append(new_item)
				update_inventory()
				self.queue_free()
			elif found_item["stacksize"] < found_item["max_stack"]:
				found_item["stacksize"] += 1
				update_inventory()
				self.queue_free()
			else:
				print('no room')
		elif !found_item:
			var new_index = player.inventory.size()
			new_item["slot"] = new_index
			player.inventory.append(new_item)
			update_inventory()
			self.queue_free()
	else:
		print("no room")
			
func new_add_to_inventory(new_item):
	# Might try refactoring later, but it works for now
	# Check if there is any items in inventory
	if !player.inventory:
		new_item["slot"] = 0
		player.inventory.append(new_item)
		update_inventory()
		self.queue_free()
		return	
	
	# check used slots
	var used_slots = []
	for index in range(player.inventory.size()):
		var item = player.inventory[index]
		used_slots.append(item["slot"])
	if player.inventory.size() < 15:
		#check if item can stack
		for index in range(player.inventory.size()):
			var item = player.inventory[index]
			if item["id"] == new_item["id"] && item["stacksize"] < item["max_stack"]:
				item["stacksize"] += 1
				update_inventory()
				self.queue_free()
				# function should end after first iteration
				return
			
			#if inventory isnt full, find the first empty slot
			# and apply that index to the slot of the item
		for i in range(15):
			if !used_slots.has(i):
				new_item["slot"] = i
				player.inventory.append(new_item)
				update_inventory()
				self.queue_free()
				return


func interact():
	var new_item = create_item_dict()
	#var item_found = check_player_inventory(new_item)
	#add_to_inventory(item_found, new_item)
	new_add_to_inventory(new_item)
