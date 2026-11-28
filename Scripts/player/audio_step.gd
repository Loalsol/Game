extends Node3D
class_name AudioRandom
var _busy := false
var targets: Array[AudioStreamPlayer3D]
func get_all_children():
	for child in get_children():
		if child.get_children().is_empty():
			targets.append(child)

func _ready() -> void:
	get_all_children()

func play() -> void:
	if _busy:
		return
	_busy = true

	var player: AudioStreamPlayer3D = targets.pick_random()
	player.play()

	while player.is_playing():
		await get_tree().physics_frame

	_busy = false
