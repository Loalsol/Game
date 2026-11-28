extends Node3D
class_name Action

@onready var interact:Interact = $StaticBody3D

func action():
	interact._interact(null)
