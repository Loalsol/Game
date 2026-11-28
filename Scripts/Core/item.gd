extends RigidBody3D

class_name Item
@export var texture:Texture2D
@export var size: Vector2
var is_fall: bool = false
@export var impulse: float = 1
@export var sound: float
func _interact_item(_body: Node3D):
	pass

@onready var audio:= $Fall

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 1

func _physics_process(delta: float) -> void:
	if is_fall:
		var bodies: Array[Node3D] = get_colliding_bodies()
		if bodies != null:
			is_fall = false
			SoundManager.emit_noise(global_position , sound)
			audio.play()
