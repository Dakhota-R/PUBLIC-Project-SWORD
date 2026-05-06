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
	ItemSprite.texture = null
	# may need to eventually load all the textures for items in inventory once
	for item in player.inventory:
		if item["slot"] == inv_index:
			ItemSprite.texture = load(items_data[item.id].Sprite_Path)
			if item.stacksize > 1:
				stack_label.text = str(item.stacksize)
	# change to instead set the item to the slot value of the item


func mouse_hover():
	pass
