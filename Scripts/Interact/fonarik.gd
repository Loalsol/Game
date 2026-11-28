extends Item

@onready var light := $SpotLight3D

func _interact_item(_body:Node3D):
	light.visible = not light.visible
	
