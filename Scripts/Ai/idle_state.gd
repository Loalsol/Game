extends State
var time
func enter(_msg: Dictionary = {}) -> void:
	time = get_tree().create_timer(10.0)
	print(name)
	actor.hrip.play()
	actor.stop_move()
func physics_update(_delta: float) -> void:
	if actor.can_see_player():
		state_machine._execute_transition($"../ChaseState" , {})
	elif actor.heard_something:
		state_machine._execute_transition($"../InvestigateState" , {})
	actor.stop_move()
	if time.time_left < 1:
		state_machine._execute_transition($"../PatrolState" , {})
