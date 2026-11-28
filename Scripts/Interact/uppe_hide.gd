extends Interact
@export var anim:AnimationPlayer
@export var audio_open:AudioStreamPlayer3D
@export var audio_close:AudioStreamPlayer3D
var is_in:bool
var is_open:bool
func _interact(_item:Item):
	if is_open:
		if is_in:
			GameManager.is_hide = true
			print(GameManager.is_hide)
		anim.play_backwards("action")
		audio_close.play()
		is_open = false
		return
	GameManager.is_hide= false
	print(GameManager.is_hide)
	anim.play("action")
	audio_open.play()
	is_open = true


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body as Player:
		is_in = true
		if !is_open:
			GameManager.is_hide = false


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body as Player:
		is_in = false
