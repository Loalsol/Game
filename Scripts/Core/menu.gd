extends Control
var lvl:String = "lvl"
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_play_pressed() -> void:
	GameManager.block = false
	get_tree().change_scene_to_file("res://Scene/lvl/" + lvl + ".tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
