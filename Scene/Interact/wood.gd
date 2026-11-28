extends ItemObj
class_name Wood
var mn:Woods 
var open: bool = false

func _ready() -> void:
	mn = get_parent_node_3d()

func _interact(item:Item):
	open = true
	freeze = false
	print(name)
	mn.is_wood()
