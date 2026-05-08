extends Control

@onready var item : Dictionary;
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var player_inventory = player.inventory
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var ItemSprite : Sprite2D = %ItemSprite
@onready var StackLabel = get_node("StackSize/Label")

func clear_selected_slot():
	item = {}
	ItemSprite.texture = null
	StackLabel.text = ""

#lmao, change this to just reflect slot 15
func update_selected_slot():
	clear_selected_slot()
	for inv_item in player.inventory:
		if inv_item.slot == 15:
			ItemSprite.texture = load(items_data[inv_item.id].Sprite_Path)
			item = inv_item
			if item.stacksize > 1:
				StackLabel.text = str(item.stacksize)
	# for item in player inventory if itemslot = 15 set item data
	#ItemSprite.texture = load(items_data[item.id].Sprite_Path)
