extends Node3D
class_name DoorMn
@export var key:String
func is_open() -> bool:
	return $StaticBody3D.is_open

func get_key() -> String:
	return key

func get_door()->Door:
	return $StaticBody3D
