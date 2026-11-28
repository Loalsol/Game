extends HBoxContainer
class_name ItemMn
@export var hand:Node3D
@export var Slots:Array[ItemSlot]
var pr_item:ItemSlot
@export var Icon:Array[TextureRect]
func _ready() -> void:
	item_active(0)
	
func get_items(i:int , item:Item) -> Item:
	if Slots[i].item_slot == null and item != null:
		Slots[i].set_item(item)
	return Slots[i].item_slot
func item_active(i:int):
	if i > 4:
		i = 0
	for slot in Slots:
		slot.is_togged = false
		slot.item_active()
	for icon in Icon:
		icon.hide()
	Icon[i].show()
	Slots[i].is_togged = true
	Slots[i].item_active()

func remove_item(i:int):
	Slots[i].item_slot = null
	Slots[i].clear()
