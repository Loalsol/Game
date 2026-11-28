extends Item
class_name CrowBar
@onready var anim:=$AnimationPlayer
@onready var hit_audio:= $Hit
func _interact_item(_body: Node3D):
	if anim.animation_finished:
		hit_audio.play()
		anim.play("Hit")
		if _body != null and _body is Wood:
			_body._interact(null)
