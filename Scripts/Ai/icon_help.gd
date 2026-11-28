extends Control

class_name IconPd
@onready var run := $Run
@onready var sound := $Sound
@onready var patrol := $Patrol
@onready var idle := $Idle
enum Icons {
	RUN,
	PATROL,
	SOUND,
	IDLE
}

func set_icon(i:Icons) -> void:
	run.visible = i == Icons.RUN
	patrol.visible = i == Icons.PATROL
	sound.visible = i == Icons.SOUND
	idle.visible = i == Icons.IDLE
