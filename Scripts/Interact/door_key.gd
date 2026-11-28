extends Door


@onready var audio:AudioStreamPlayer3D = $"../OpenKey"

var open: bool = false
func _interact(item:Item , _ai:bool = false):
	if item == null and !open:
		audio_close.play()
		return
	elif open:
		if _ai and !wood:
			open_the_door()
			return
		elif !wood:
			open_the_door()
			SoundManager.emit_noise(global_position , 12.0)
			return
	elif item.name == $"..".get_key() and !open:
		open = true
		audio.play()
		return

func interact_ai():
	_interact(null , true)
