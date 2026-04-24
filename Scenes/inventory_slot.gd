extends Control

@onready var inv_row = get_parent()
@onready var inv_index = self.get_index()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var ItemSprite = get_node("ItemContainer/ItemSprite")
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array

@export var item : Dictionary;

var row_index : int;

func _ready() -> void:	
	add_to_group("InventorySlots")
	if inv_row.name == "HotbarCopy":
		row_index = 0
	elif inv_row.name == "InvRow2":
		row_index = 1
	elif inv_row.name == "InvRow3":
		row_index = 2
		
func _process(delta: float) -> void:
	pass

func set_inventory_slot():
	if len(player.inventory) >= inv_index + 1:
		item = player.inventory[inv_index]
	
	#if item.slot == 0 || item.slot <5:
		#print('hit')
	
	#print(item)
