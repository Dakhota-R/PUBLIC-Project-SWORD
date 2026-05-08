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

@export var obstacles = []

@export var inventory = []
@export var max_inventory = 3

var inventory_open = false
var interact_object;
var walk : bool;
var is_moving = false

#TODO: Add turning without moving

func _ready() -> void:
	add_to_group("Player")
	for tile in spawn_tiles:
		obstacles.append(tile)
	
func _process(delta: float) -> void:
	if !inventory_open:
		if Input.is_action_just_released("mouse_left") or Input.is_action_just_pressed("Interact"):
			if $up.is_colliding() and direction == "up":
				interact_object = $up.get_collider()
			if $left.is_colliding() and direction == "left":
				interact_object = $left.get_collider()
			if $right.is_colliding() and direction == "right":
				interact_object = $right.get_collider()
			if $down.is_colliding() and direction == "down":
				interact_object = $down.get_collider()
			if interact_object:
				interact_object.interact()
			interact_object = null


func _physics_process(delta: float) -> void:
	if inventory_open:
		$AnimatedSprite2D.frame = 0
		return
	if !sprite_node_pos_tween or !sprite_node_pos_tween.is_running():
		
		if Input.is_action_pressed("ui_up"):
			direction = "up"
			if !$up.is_colliding():
				if _check_can_move(Vector2i(0, -1)):
					_move(Vector2i(0, -1))
				elif !_check_can_move(Vector2i(0, -1)):
					$AnimatedSprite2D.play("Moving Up")
					$AnimatedSprite2D.frame = 0
			elif $up.is_colliding():
				$AnimatedSprite2D.play("Moving Up")
				$AnimatedSprite2D.frame = 0

		elif Input.is_action_pressed("ui_left"):
			direction = "left"
			if !$left.is_colliding():
				if _check_can_move(Vector2i(-1, 0)):
					_move(Vector2i(-1, 0))
				elif !_check_can_move(Vector2i(-1, 0)):
					$AnimatedSprite2D.play("Moving Sideways")
					$AnimatedSprite2D.flip_h = true
					$AnimatedSprite2D.frame = 0
			elif $left.is_colliding():
				$AnimatedSprite2D.play("Moving Sideways")
				$AnimatedSprite2D.flip_h = true
				$AnimatedSprite2D.frame = 0

		elif Input.is_action_pressed("ui_down"):
			direction = "down"
			if !$down.is_colliding():
				if _check_can_move(Vector2i(0, 1)):
					_move(Vector2i(0, 1))
				elif !_check_can_move(Vector2i(0, 1)):
					$AnimatedSprite2D.play("Moving")
					$AnimatedSprite2D.frame = 0
			elif $down.is_colliding():
				$AnimatedSprite2D.play("Moving")
				$AnimatedSprite2D.frame = 0
		
		elif Input.is_action_pressed("ui_right"):
			direction = "right"
			if !$right.is_colliding():
				if _check_can_move(Vector2i(1, 0)):
					_move(Vector2i(1, 0))
				elif !_check_can_move(Vector2i(1, 0)):
					$AnimatedSprite2D.play("Moving Sideways")
					$AnimatedSprite2D.flip_h = false
					$AnimatedSprite2D.frame = 0
			elif $right.is_colliding():
				$AnimatedSprite2D.play("Moving Sideways")
				$AnimatedSprite2D.flip_h = false
				$AnimatedSprite2D.frame = 0
		else:
			$AnimatedSprite2D.frame = 0
			# need to find a way to delay this
			# so i can turn without pausing
			is_moving = false
			
		print(is_moving)
		#if Input.is_action_just_pressed("ui_test"):
			#_tile_test()
		
func _tile_test():
	var position = Vector2i(self.position - Vector2(0,6))
	var player_pos = (position-Vector2i(16,16))/32
	var global_position = self.global_position
	if !cells.has(player_pos):
		god_mode = true
		print('out of bounds')
	else: 
		god_mode = !god_mode
		
func _check_can_move(input_position):
	var next_pos = ((Vector2i(self.position)-Vector2i(16,16))/32) + input_position
	if (!cells.has(next_pos) || obstacles.has(next_pos)) && not god_mode:
		return false
	return true
		
func _move(dir: Vector2):
	is_moving = true
	if dir.x < 0:
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("Moving Sideways")
	elif dir.x > 0:
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("Moving Sideways")
	elif dir.y > 0:
		$AnimatedSprite2D.play("Moving")
	elif dir.y < 0:
		$AnimatedSprite2D.play("Moving Up")
	global_position += dir * tile_size
	$AnimatedSprite2D.global_position -= dir * tile_size
	
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	#TRANS_LINEAR allows for smooth movement in the Tween
	sprite_node_pos_tween.tween_property($AnimatedSprite2D, "global_position", global_position-offset,  0.185).set_trans(Tween.TRANS_LINEAR)
