extends Interact
@export var key:Item
@export var color:ColorRect
@onready var audio:= $Car
var is_inter:bool
func _interact(_item:Item):
	if _item.name == key.name:
		audio.play()
		is_inter = true
		print(is_inter)
func _physics_process(delta: float) -> void:
	if is_inter and color.color.a < 1:
		print(color.color.a)
		color.color.a += 0.01
	elif color.color.a > 0.9:
		get_tree().change_scene_to_file("res://Scene/lvl/lvl2.tscn")
