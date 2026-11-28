extends CharacterBody3D

class_name Player
@export var SPEED: float = 3
@export var JUMP_VELOCITY: float = 3
@export var MOUSE_SENSEVITY : float = 0.5
@export var TILT_LOWER_LIMIT := deg_to_rad(-90.0)
@export var TILT_UPPER_LIMIT := deg_to_rad(90.0)
@export var CAMERA_CONTROLLER : Node3D

@onready var ray_cast: RayCast3D = $Head/RayCast3D
@onready var audio_mn: Node3D = $AudioStep
@onready var hand: Marker3D = $Head/Hand

@export var item_mn:ItemMn
var item_hand:int = 0
var _mouse_input: bool = false
var _mouse_rt : Vector3
var _rotation_input: float
var _title_input: float
var _pl_rt : Vector3
var _cm_rt : Vector3

var _is_cr: bool = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if GameManager.ui_open or GameManager.block:
		return
	elif event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			item_hand = (item_hand - 1 + 4) % 4
			print(item_hand)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			item_hand = (item_hand - 1 + 4) % 4
			print(item_hand)
		item_mn.item_active(item_hand)
	if event.is_action_pressed("action"):
		if ray_cast.is_colliding():
			var node: Node3D = ray_cast.get_collider()
			if node as Interact:
				node._interact(item_mn.get_items(item_hand , null))
	elif event.is_action_pressed("item"):
		if item_mn.get_items(item_hand , null) != null:
			drop_item(item_mn.get_items(item_hand , null))
		elif ray_cast.is_colliding():
			var node: Node3D = ray_cast.get_collider()
			if node as Item:
				give_item(node)
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event.is_action_pressed("item_interact"):
		var held_item: Item = item_mn.get_items(item_hand ,null)
		if held_item != null:
			held_item._interact_item(ray_cast.get_collider())
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _update_camera(delta):
	_mouse_rt.x += _title_input * delta
	_mouse_rt.x = clamp(_mouse_rt.x, TILT_LOWER_LIMIT , TILT_UPPER_LIMIT)
	_mouse_rt.y += _rotation_input * delta
	
	_pl_rt = Vector3(0.0 , _mouse_rt.y , 0.0)
	_cm_rt = Vector3(_mouse_rt.x, 0.0, 0.0)
	
	CAMERA_CONTROLLER.transform.basis = Basis.from_euler(_cm_rt)
	CAMERA_CONTROLLER.rotation.z = 0.0
	
	global_transform.basis = Basis.from_euler(_pl_rt)
	
	_rotation_input = 0.0
	_title_input = 0.0

func _unhandled_input(event: InputEvent) -> void:
	
	_mouse_input = event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED 
	if _mouse_input:
		_rotation_input = -event.relative.x * MOUSE_SENSEVITY
		_title_input = -event.relative.y * MOUSE_SENSEVITY
func _physics_process(delta: float) -> void:
	if GameManager.ui_open or GameManager.block:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	_update_camera(delta)
	if GameManager.ui_open:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		if is_on_floor():
			audio_mn.play()
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
func toggle_crouch():
	if _is_cr:
		pass
	else:
		pass

func give_item(item: Item):
	item.freeze = true
	item.reparent(hand)
	item.global_position = hand.global_position
	item.global_rotation = hand.global_rotation
	item_mn.get_items(item_hand , item)

func drop_item(item: Item):
	item.is_fall = true
	item.reparent(get_tree().current_scene)
	item.freeze = false
	item.apply_central_impulse(-CAMERA_CONTROLLER.global_transform.basis.z * item.impulse)
	item_mn.remove_item(item_hand)
