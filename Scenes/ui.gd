extends CanvasLayer

@onready var inventory_slots = get_child(0).get_children()
@onready var player_inventory = get_tree().get_first_node_in_group("Player").inventory
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var inventory_node = get_tree().root.get_node("MainScene/Inventory")

@onready var background_sprite = preload("res://Assets/Sprites/Inventory_slot_unhovered.png")
@onready var hovered_background_sprite = preload("res://Assets/Sprites/inventory_slot_hovered.png")

@onready var current_hover : int = 0;

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory()
	
	if self.visible:
		if Input.is_action_just_released("scroll_wheel_down"):
			current_hover = current_hover + 1 if current_hover < 4 else 0
		if Input.is_action_just_pressed("scroll_wheel_up"):
			current_hover = current_hover - 1 if current_hover > 0 else 4
		update_hover()
		
func _ready() -> void:
	add_to_group("Inventory")
	update_hover()

func toggle_inventory():
	if self.visible == true:
		close()
	elif self.visible == false:
		open()
		
func update_inventory():
	for slot in inventory_slots:
		slot.set_inventory_slot()
	
func open():
	# update inventory on open
	update_inventory()
	self.visible = true
	
func close():
	self.visible = false
	
func update_hover():
	for i in range(inventory_slots.size()):
		var slot = inventory_slots[i]
		if i != current_hover:
			inventory_slots[i].get_child(0).texture = background_sprite
		elif i == current_hover:
			inventory_slots[i].get_child(0).texture = hovered_background_sprite
		set_inventory_hover()
			
func set_inventory_hover():
	inventory_node.current_hover = current_hover
