extends Interact

@export var light:OmniLight3D
@export var on:bool = false 
@export var enegry:float = 1
func _ready() -> void:
	if on:
		light.visible = true
	else:
		light.visible = false

func _interact(_item:Item):
	if light == null:
		return
	elif on:
		$OffAudio.play()
		light.visible = not light.visible
		on = false
	else:
		$OnAudio.play()
		light.visible = not light.visible
		on = true

func get_on():
	return on
