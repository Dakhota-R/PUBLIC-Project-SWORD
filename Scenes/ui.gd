extends CanvasLayer

@onready var inventory_slots = get_child(0).get_children()
@onready var player_inventory = get_tree().root.get_node("MainScene/Player").inventory
@onready var items_data = get_tree().root.get_node("MainScene/Manager").items_data_array

@onready var battery_sprite = preload("res://Assets/Sprites/Items/Battery Item.png")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory()
		
func _ready() -> void:
	add_to_group("Inventory")

func update_inventory():
	for i in player_inventory.size():
		if i < 5:
			var val = player_inventory[i]
			if val:
				var loaded_sprite : Resource;
				var sprite_path : String;
				var item_stacksize : int;
				for item in items_data:
					if int(item["Item_ID"]) == val.id:
						item_stacksize = val.stacksize
						sprite_path = item["Sprite_Path"]
						loaded_sprite = load(sprite_path)
				inventory_slots[i].get_child(1).get_child(0).texture = loaded_sprite
				if item_stacksize > 1:
					inventory_slots[i].get_child(2).get_child(0).text = str(item_stacksize)

func toggle_inventory():
	update_inventory()
	self.visible = !self.visible
