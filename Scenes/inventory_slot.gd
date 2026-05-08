extends Control

@onready var inv_row = get_parent()
@onready var inv_index = self.get_index()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var ItemSprite = get_node("ItemContainer/ItemSprite")
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var stack_label = get_node("StackSize/Label")

@export var item : Dictionary;
@export var hovered : bool;

# consider using hovered to add selected item to a selection box

var row_index : int;

func _ready() -> void:	
	add_to_group("InventorySlots")

func clear_inventory_slot():
	ItemSprite.set_texture(null)
	item = {}
	stack_label.text = ""
	
# The idea is for this to load the information from player inventory withouting needing
# to be set from another script
func set_inventory_slot():
	clear_inventory_slot()
	# may need to eventually load all the textures for items in inventory once
	for inv_item in player.inventory:
		if inv_item["slot"] == inv_index:
			# this isnt working becouse the index will change
			# need to pull based on slot
			item = inv_item
			print(inv_item)
			ItemSprite.texture = load(items_data[inv_item.id].Sprite_Path)
			if inv_item.stacksize > 1:
				stack_label.text = str(inv_item.stacksize)
	# change to instead set the item to the slot value of the item


func mouse_hover():
	pass
