extends Area3D

@onready var lvl:Lvl = $".."


func _on_body_entered(body: Node3D) -> void:
	if body as CharacterBody3D:
		body.position = lvl.spawn.position
