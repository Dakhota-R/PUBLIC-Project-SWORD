extends Control

@onready var inv_row = get_parent()
@onready var inv_index = self.get_index()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var ItemSprite = get_node("ItemContainer/ItemSprite")
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var stack_label = get_node("StackSize/Label")

@export var item : Dictionary;
@export var hovered : bool;

func _ready() -> void:	
	add_to_group("InventorySlots")

func clear_inventory_slot():
	ItemSprite.set_texture(null)
	item = {}
	stack_label.text = ""
	
func set_inventory_slot():
	clear_inventory_slot()
	# may need to eventually load all the textures for items in inventory once
	for inv_item in player.inventory:
		if inv_item["slot"] == inv_index:
			item = inv_item
			ItemSprite.texture = load(items_data[inv_item.id].Sprite_Path)
			if inv_item.stacksize > 1:
				stack_label.text = str(inv_item.stacksize)

func mouse_hover():
	pass

# Inventory needs to be cleared each time its set 
# in order for any empty slots to have textures and data removed
# THIS IS IMPORTANT TO REMEMBER ALWAYS
