extends OmniLight3D

@export var anim:AnimationPlayer
# Called when the node enters the scene tree for the first time.
func play():
	anim.play("Light_police")
