extends Panel
class_name ItemSlot
@onready var texture:TextureRect = $TextureRect
var item_slot:Item
var is_togged:bool

	
func set_item(item:Item):
	item_slot = item
	texture.texture = item.texture
	texture.size = item.size
func item_active():
	if item_slot == null:
		return
	if is_togged:
		item_slot.visible = true
		item_slot.process_mode = Node.PROCESS_MODE_INHERIT
	else :
		item_slot.visible = false
		item_slot.process_mode = Node.PROCESS_MODE_DISABLED

func clear():
	texture.texture = null
	texture.size = Vector2(0,0)
