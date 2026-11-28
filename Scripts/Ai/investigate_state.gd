extends State

@export var wait_time:float = 4.0

var timer: float = 0.0

func enter(_msg: Dictionary = {}) -> void:
	print(name)
	timer = 0.0
	actor.nav.target_position = actor.last_heard_position
func physics_update(_delta: float) -> void:
	if actor.can_see_player():
		state_machine._execute_transition($"../ChaseState" , {})
		return
	if actor.heard_something:
		actor.heard_something = false
		actor.nav.target_position = actor.last_heard_position
	if not actor.nav.is_navigation_finished():
		actor.move_to_target(actor.patrol_sp)
		actor.open_door()
		#actor.rotate_to_target(actor.last_heard_position , _delta)
		if abs(actor.blend.x) < 0.1 and abs(actor.blend.z) < 0.1:
			state_machine._execute_transition($"../IdleState" , {})
		return
	state_machine._execute_transition($"../IdleState" , {})
	
