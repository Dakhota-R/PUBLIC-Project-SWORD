extends CharacterBody2D
# Control D selects instances of the same variable
const tile_size: Vector2 = Vector2(32,32)
var sprite_node_pos_tween: Tween

@export  var god_mode = false
var offset = Vector2(0,8)
var direction = "down"

#@onready var tile_map = $"../TileMapLayer"
@onready var cells = get_tree().get_first_node_in_group("Manager").map_cells
@onready var spawn_tiles = get_tree().get_first_node_in_group("Manager").spawn_cells
@onready var rays = [$up, $down, $left, $right]
@onready var player_sprite = $AnimatedSprite2D

@export var obstacles = []

# May be better to move inventory to a singleton 
# if a singleton is just a way to save data
@export var inventory = []
@export var max_inventory = 3

var turn_delay = 4 # frames

var inventory_open = false
var interact_object;
var is_moving = false

#TODO: Refactor movement code

func _ready() -> void:
	add_to_group("Player")
	for tile in spawn_tiles:
		obstacles.append(tile)
	
func _process(_delta: float) -> void:
	if !inventory_open:
		if Input.is_action_just_released("mouse_left") or Input.is_action_just_pressed("Interact"):
			if rays[0].is_colliding() and direction == "up":
				interact_object = rays[0].get_collider()
			if rays[1].is_colliding() and direction == "down":
				interact_object = rays[1].get_collider()
			if rays[2].is_colliding() and direction == "left":
				interact_object = rays[2].get_collider()
			if rays[3].is_colliding() and direction == "right":
				interact_object = rays[3].get_collider()
			if interact_object:
				interact_object.interact()
			interact_object = null


func _physics_process(_delta: float) -> void:
	if inventory_open:
		player_sprite.frame = 0
		return
		
	if !sprite_node_pos_tween or !sprite_node_pos_tween.is_running():
		
		# UP LOGIC
		if Input.is_action_just_pressed("ui_up"):
			for i in range(turn_delay):
				await get_tree().physics_frame
			player_sprite.play("Moving Up")
			player_sprite.frame = 0
			is_moving = true
			direction = "up"	
		elif Input.is_action_pressed("ui_up") and is_moving:
			direction = "up"
			if !rays[0].is_colliding():
				if _check_can_move(Vector2i(0, -1)):
					_move(Vector2i(0, -1))
				elif !_check_can_move(Vector2i(0, -1)):
					player_sprite.play("Moving Up")
					player_sprite.frame = 0
			elif rays[0].is_colliding():
				player_sprite.play("Moving Up")
				player_sprite.frame = 0

		# LEFT LOGIC
		elif Input.is_action_just_pressed("ui_left"):
			for i in range(turn_delay):
				await get_tree().physics_frame
			player_sprite.play("Moving Sideways")
			player_sprite.flip_h = true
			player_sprite.frame = 0
			is_moving = true
			direction = "left"	
		elif Input.is_action_pressed("ui_left") and is_moving:
			direction = "left"
			if !rays[2].is_colliding():
				if _check_can_move(Vector2i(-1, 0)):
					_move(Vector2i(-1, 0))
				elif !_check_can_move(Vector2i(-1, 0)):
					player_sprite.play("Moving Sideways")
					player_sprite.flip_h = true
					player_sprite.frame = 0
			elif rays[2].is_colliding():
				player_sprite.play("Moving Sideways")
				player_sprite.flip_h = true
				player_sprite.frame = 0

		# DOWN LOGIC
		elif Input.is_action_just_pressed("ui_down"):
			for i in range(turn_delay):
				await get_tree().physics_frame
			player_sprite.play("Moving")
			player_sprite.frame = 0
			is_moving = true
			direction = "down"	
		elif Input.is_action_pressed("ui_down") and is_moving:
			direction = "down"
			if !rays[1].is_colliding():
				if _check_can_move(Vector2i(0, 1)):
					_move(Vector2i(0, 1))
				elif !_check_can_move(Vector2i(0, 1)):
					player_sprite.play("Moving")
					player_sprite.frame = 0
			elif rays[1].is_colliding():
				player_sprite.play("Moving")
				player_sprite.frame = 0
		
		# RIGHT LOGIC
		elif Input.is_action_just_pressed("ui_right"):
			for i in range(turn_delay):
				await get_tree().physics_frame
			player_sprite.play("Moving Sideways")
			player_sprite.flip_h = false
			player_sprite.frame = 0
			is_moving = true
			direction = "right"	
		elif Input.is_action_pressed("ui_right") and is_moving:
			direction = "right"
			if !rays[3].is_colliding():
				if _check_can_move(Vector2i(1, 0)):
					_move(Vector2i(1, 0))
				elif !_check_can_move(Vector2i(1, 0)):
					player_sprite.play("Moving Sideways")
					player_sprite.flip_h = false
					player_sprite.frame = 0
			elif rays[3].is_colliding():
				player_sprite.play("Moving Sideways")
				player_sprite.flip_h = false
				player_sprite.frame = 0
		else:
			player_sprite.frame = 0
			is_moving = false

		
func _check_can_move(input_position):
	var next_pos = ((Vector2i(self.position)-Vector2i(16,16))/32) + input_position
	if (!cells.has(next_pos) || obstacles.has(next_pos)) && not god_mode:
		return false
	return true
		
func _move(dir: Vector2):
	is_moving = true
	if dir.x < 0:
		player_sprite.flip_h = true
		player_sprite.play("Moving Sideways")
	elif dir.x > 0:
		player_sprite.flip_h = false
		player_sprite.play("Moving Sideways")
	elif dir.y > 0:
		player_sprite.play("Moving")
	elif dir.y < 0:
		player_sprite.play("Moving Up")
	global_position += dir * tile_size
	player_sprite.global_position -= dir * tile_size
	
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	#TRANS_LINEAR allows for smooth movement in the Tween
	sprite_node_pos_tween.tween_property(player_sprite, "global_position", global_position-offset,  0.185).set_trans(Tween.TRANS_LINEAR)
