extends Control

@onready var inv_row = get_parent()
@onready var inv_index = self.get_index()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var ItemSprite = get_node("ItemContainer/ItemSprite")
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var stack_label = get_node("StackSize/Label")

@export var item : Dictionary;

@export var hovered : bool = false;

var row_index : int;

func _ready() -> void:	
	add_to_group("InventorySlots")

func set_inventory_slot():
	# change to instead set the item to the slot value of the item
	if len(player.inventory) >= inv_index + 1:
		item = player.inventory[inv_index]
		ItemSprite.texture = load(items_data[item.id].Sprite_Path)
		if item.stacksize > 1:
			stack_label.text = str(item.stacksize)

func mouse_hover():
	pass
