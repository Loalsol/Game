extends Interact
class_name Door
@export var audio_close: AudioStreamPlayer3D
@export var audio_open: AudioStreamPlayer3D
@export var anim: AnimationPlayer
var wood:bool
var is_open:bool = false
func _interact(_item:Item , _ai:bool = false):
	if _ai and !wood:
		open_the_door()
		return
	elif !wood:
		SoundManager.emit_noise(global_position , 12.0)
		open_the_door()

func interact_ai():
	_interact(null , true)

func open_the_door():
	if !is_open:
		anim.play_backwards("action")
		audio_open.play()
		is_open = true
		return
	else:
		anim.play("action")
		audio_close.play()
		is_open = false
		return
