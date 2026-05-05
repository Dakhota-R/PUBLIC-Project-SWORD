extends CanvasLayer

@onready var inventory_slots = get_child(0).get_children()
@onready var player_inventory = get_tree().get_first_node_in_group("Player").inventory
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array

@onready var battery_sprite = preload("res://Assets/Sprites/Items/Battery Item.png")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory()
		
func _ready() -> void:
	add_to_group("Inventory")

func toggle_inventory():
	self.visible = !self.visible
