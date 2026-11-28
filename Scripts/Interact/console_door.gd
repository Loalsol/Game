extends Interact
@export var audio_close: AudioStreamPlayer3D
@export var audio_open: AudioStreamPlayer3D
@export var anim: AnimationPlayer

@export var is_open:bool = false

func _interact(_item:Item):
	if !is_open:
		anim.play_backwards("action")
		audio_open.play()
		is_open = true
		return
