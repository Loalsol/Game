extends Item

@onready var line: Label3D = $Label3D
func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 1
	line.text = String.num_int64(randi_range(1000,9999))
