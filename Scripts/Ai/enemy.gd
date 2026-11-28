extends CharacterBody3D
class_name Enemy
@onready var nav:NavigationAgent3D = $NavigationAgent3D
@onready var ray_cast: RayCast3D = $RayCast3D
@onready var audio_manager: AudioRandom = $AudioRandom
@onready var visible_ray:RayCast3D= $Visible
@onready var timer:Timer = $TimerChase
@export var view_distance:float = 10
@export var view_angle:float = 90
@export var hearing_multiplayer: float = 1.0
@export var player:CharacterBody3D
@export var patrol: Node3D
@export var patrol_sp:float = 2.0
@export var chase_sp:float = 4.0
@export var run_ambience: AudioStreamPlayer
@export var anim:AnimationTree
@export var ambience: AudioStreamPlayer
@export var rev: AudioStreamPlayer3D
@export var hrip: AudioStreamPlayer3D

var blend: Vector3
var last_heard_position: Vector3
var heard_something:bool = false
var patrol_points: Array[Node]
var is_attack = false
func _ready() -> void:
	SoundManager.noise_emitted.connect(_on_noise_emitted)
	patrol_points = patrol.get_children()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func move_to_target(sp: float) -> void:
	if nav.is_navigation_finished():
		velocity.x = 0
		velocity.z = 0
		return
	anim["parameters/TimeScale/scale"] = 5
	var nx_pos = nav.get_next_path_position()
	var dir = global_position.direction_to(nx_pos)
	audio_manager.play()
	velocity.x = dir.x * sp
	velocity.z = dir.z * sp
	update_anim(sp)
	move_and_slide()
	
func stop_move():
	anim["parameters/TimeScale/scale"] = 2
	anim.set("parameters/Speed/blend_position" , 0)
	velocity.x = 0
	velocity.z = 0
	move_and_slide()



func rotate_to_target(target: Vector3, delta: float) -> void:
	target.y = global_position.y
	var dir = target - global_position
	if dir.length_squared() < 0.001:
		return
		
	var target_rotation = atan2(
		-dir.x ,
		-dir.z
	)
	
	rotation.y = lerp_angle(
		rotation.y,
		target_rotation,
		5.0 * delta
	)

func _on_noise_emitted(sound_position: Vector3 , radius: float) -> void:
	var distance = global_position.distance_to(sound_position)
	if distance > radius * hearing_multiplayer:
		return
		
	last_heard_position = sound_position
	heard_something = true

func open_door() -> bool:
	if ray_cast.is_colliding():
		var body: Node3D = ray_cast.get_collider()
		if body as Door:
			if body.is_open:
				return false
			body.interact_ai()
	return false

func can_see_player() -> bool:
	if player == null:
		return false
	
	var dir = (player.global_position - global_position).normalized()
	var forward = -global_transform.basis.z
	
	var angle = rad_to_deg(acos(clamp(
		forward.dot(dir) , -1.0, 1.0
	)))
	
	if angle > view_angle / 2.0:
		return false
	if global_position.distance_to(player.global_position) > view_distance:
		return false
	visible_ray.target_position = visible_ray.to_local(player.global_position)
	visible_ray.force_raycast_update()
	print(visible_ray.is_colliding() and visible_ray.get_collider() == player and !GameManager.is_hide)
	return visible_ray.is_colliding() and visible_ray.get_collider() == player and !GameManager.is_hide
	

func attack():
	if ray_cast.is_colliding():
		var body: Node3D = ray_cast.get_collider()
		if body.name == player.name:
			is_attack = true
			GameManager.block = true
			anim.set("parameters/Slap/request" , AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
			print(anim.get("parameters/Slap/active"))
			$Scream.play()
			await get_tree().create_timer(3).timeout
			get_tree().change_scene_to_file("res://Scene/menu.tscn")

func ambience_def():
	if ambience != null:
		ambience.play()
	run_ambience.stop()
func ambience_run():
	if ambience != null:
		ambience.stop()
	run_ambience.play()
	
func update_anim(sp:float):
	var current_vel = velocity
	if sp == patrol_sp:
		blend = current_vel / 5.0
	else:
		blend = current_vel
	anim.set("parameters/Speed/blend_position" , Vector2(blend.x , blend.z * -1))
