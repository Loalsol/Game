extends Node3D
class_name Woods
@export var dm: DoorMn
var woods:Array[Node]
var door: Door
var i = 0
func _ready() -> void:
	door = dm.get_door()
	woods = get_children()
	door.wood = true
	

func is_wood():
	if woods != null:
		while i < woods.size():
			if !woods[i].open:
				print(woods[i].name)
				door.wood = true
				return
			i += 1
		door.wood = false
		return 
	door.wood = false
	return
