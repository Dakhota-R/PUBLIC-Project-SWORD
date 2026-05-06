extends CanvasLayer

@onready var inventory_slots = get_child(0).get_children()
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var player_inventory = player.inventory
@onready var items_data = get_tree().get_first_node_in_group("Manager").items_data_array
@onready var hotbar = get_tree().root.get_node("MainScene/Hotbar")

@onready var battery_sprite = preload("res://Assets/Sprites/Items/Battery Item.png")

@onready var background_sprite = preload("res://Assets/Sprites/Inventory_slot_unhovered.png")
@onready var hovered_background_sprite = preload("res://Assets/Sprites/inventory_slot_hovered.png")

var current_hover : int;
# current hover is being overridden by hotbar script before closing the inventory,
# causing it to be unable to set the hotbar position on close
# try setting hotbar position from hotbar script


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
		elif Input.is_action_just_pressed("ui_left") or Input.is_action_just_released("scroll_wheel_up"):
			current_hover = current_hover - 1 if current_hover > 0 else 14
		elif Input.is_action_just_pressed("ui_right") or Input.is_action_just_released("scroll_wheel_down"):
			current_hover = current_hover + 1 if current_hover < 14 else 0
		update_hover()
		
func _ready() -> void:
	add_to_group("Inventory")
	update_hover()

func toggle_inventory():
	if self.visible:
		close_inventory()
	elif !self.visible:
		open_inventory()

func update_hover():
	for i in range(inventory_slots.size()):
		var slot = inventory_slots[i]
		if i != current_hover:
			inventory_slots[i].get_child(0).texture = background_sprite
		elif i == current_hover:
			inventory_slots[i].get_child(0).texture = hovered_background_sprite
			
func select_item():
	pass
	# selected slot position = hovered slot - 10 (to show above hovered slot)
	# selectedslot texture = selected item
	# texture of selected item in slot = .7 transparency

func place_selected_item():
	pass
	# if hovered slot contains item:
	# selected slot texture = hovered slot textre
	# and hovered slot texture = selected slot texture
	# selected slot data = hovered slot data
	# hovered slot data = selected slot data
	

func open_inventory():
	self.visible = true
	player.inventory_open = true
	
func close_inventory():
	# if selected slot contains item
	# first empty slot becomes selected slot
	self.visible = false
	player.inventory_open = false
	
