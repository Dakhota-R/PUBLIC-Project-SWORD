extends Control

@onready var inv_row = get_parent()
@onready var inv_index = self.get_index()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var ItemSprite = get_node("ItemContainer/ItemSprite")
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var stack_label = get_node("StackSize/Label")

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

func set_inventory_slot():
	if len(player.inventory) >= inv_index + 1:
		item = player.inventory[inv_index]
		ItemSprite.texture = load(items_data[item.id].Sprite_Path)
		if item.stacksize > 1:
			stack_label.text = str(item.stacksize)
