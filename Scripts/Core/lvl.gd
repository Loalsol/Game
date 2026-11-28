extends Node3D

class_name Lvl
@onready var spawn: Node3D = $Spawn
@onready var pl: CharacterBody3D = $player
func _ready() -> void:
	pl.position = spawn.position
