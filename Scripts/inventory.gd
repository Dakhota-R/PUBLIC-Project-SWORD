extends CanvasLayer

@onready var inventory_slots = get_child(0).get_children()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var player_inventory = player.inventory
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var hotbar = get_tree().root.get_node("MainScene/Hotbar")

@onready var battery_sprite = preload("res://Assets/Sprites/Items/Battery Item.png")

@onready var background_sprite = preload("res://Assets/Sprites/Inventory_slot_unhovered.png")
@onready var hovered_background_sprite = preload("res://Assets/Sprites/inventory_slot_hovered.png")

@onready var selected_item_slot : Node = %SelectedItem

var selected_item : Dictionary;


var current_hover : int;

#TODO: Make hotbar update on close when replacing selected item

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory()
	
	if self.visible:
		# consider changing so that when using directional inputs
		# it wraps around instead of continuing through the entire inventoryw
		if Input.is_action_just_pressed("ui_up"):
			current_hover = current_hover - 5 if current_hover > 4 else current_hover + 10
		elif Input.is_action_just_pressed("ui_down"):
			current_hover = current_hover + 5 if current_hover < 10 else current_hover - 10		
		elif Input.is_action_just_pressed("ui_left"):
			if (current_hover > 0 && current_hover < 5) or (
				current_hover > 5 && current_hover < 10) or (
				current_hover > 10 && current_hover < 15):
				current_hover -= 1
			else:
				current_hover += 4
		elif Input.is_action_just_released("scroll_wheel_up"):
			current_hover = current_hover - 1 if current_hover > 0 else 14
		elif Input.is_action_just_pressed("ui_right"):
			if (current_hover >= 0 && current_hover < 4) or (
				current_hover >= 5 && current_hover < 9) or (
				current_hover >= 10 && current_hover < 14):
				current_hover += 1
			else:
				current_hover -= 4
		elif Input.is_action_just_released("scroll_wheel_down"):
			current_hover = current_hover + 1 if current_hover < 14 else 0
		elif Input.is_action_just_pressed("Interact"):
			select_item()
		update_hover()
		

		
func _ready() -> void:
	add_to_group("Inventory")
	update_hover()

func toggle_inventory():
	if self.visible:
		close_inventory()
	elif !self.visible:
		open_inventory()

func update_inventory():
	for slot in inventory_slots:
		slot.set_inventory_slot()

func update_selected_slot():
	selected_item_slot.update_selected_slot()

func update_hover():
	for i in range(inventory_slots.size()):
		var slot = inventory_slots[i] # unused, will leave in for now
		if i != current_hover:
			inventory_slots[i].get_child(0).texture = background_sprite
			inventory_slots[i].hovered = false
		elif i == current_hover:
			inventory_slots[i].get_child(0).texture = hovered_background_sprite
			inventory_slots[i].hovered = true
			
	
func select_item():
	selected_item = selected_item_slot.item
	var temp_index : int;
	temp_index = current_hover
	if selected_item:
		selected_item.slot = temp_index
	if inventory_slots[current_hover].item != {}:
		inventory_slots[current_hover].item.slot = 15
	update_inventory()
	update_selected_slot()
	
func replace_selected_item():
	if selected_item_slot.item:
		var used_slots = []
		for item in player_inventory:
			used_slots.append(item.slot)
		for i in range(15):
			if !used_slots.has(i):
				selected_item_slot.item.slot = i
				return

func open_inventory():
	self.visible = true
	player.inventory_open = true
	
func close_inventory():
	# if selected slot contains item
	# first empty slot becomes selected slot
	replace_selected_item()
	update_inventory()
	update_selected_slot()	
	
	self.visible = false
	player.inventory_open = false
	
