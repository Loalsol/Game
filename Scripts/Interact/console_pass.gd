extends Interact

@onready var audio:= $CogitoQuestComplete
@export var action:Action
@export var list:Item
@onready var menu:CanvasLayer = $CanvasLayer
@onready var line:LineEdit = $CanvasLayer/Password/VBoxContainer/LineEdit
var is_open: bool = false
func _interact(_item:Item):
	if menu != null:
		GameManager.ui_open = true
		menu.show()
		is_open = true
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		if is_open:
			if list.line.text == line.text:
				action.action()
				menu.queue_free()
				is_open = false
				GameManager.ui_open = false
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				audio.play()
				SoundManager.emit_noise(global_position , 10)
	if event.is_action_pressed("ui_cancel"):
		if is_open:
			GameManager.ui_open = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			menu.hide()
			is_open = false
			
