extends Interact

@export var audio_open: AudioStreamPlayer3D
@export var audio_close: AudioStreamPlayer3D 
@export var anim: AnimationPlayer
@export var is_open:bool = false

@export var stor: String 

func _interact(_item:Item):
	SoundManager.emit_noise(global_position , 12)
	if is_open:
		anim.play_backwards("open_" + stor)
		audio_close.play()
		is_open = false
		return
	anim.play("open_" + stor)
	audio_open.play()
	is_open = true
