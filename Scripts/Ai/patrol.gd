extends State
var i = 0
var j = 0

func enter(_msg: Dictionary = {}) -> void:
	print(name)
	i = randi_range(0 , actor.patrol_points.size() - 1)
	if i == j:
		if i == (actor.patrol_points.size() - 1):
			i -= 1
		elif i >= 0:
			i += 1
		j = i
		return
	j = i
		
func physics_update(_delta: float) -> void:
	if actor.can_see_player():
		state_machine._execute_transition($"../ChaseState" , {})
	elif actor.heard_something:
		state_machine._execute_transition($"../InvestigateState" , {})
	if actor.patrol_points.is_empty():
		return
	var target = actor.patrol_points[i]
	
	actor.nav.target_position = target.global_position
	actor.move_to_target(actor.patrol_sp)
	#actor.rotate_to_target(target.global_position, _delta)
	if actor.nav.is_navigation_finished():
		state_machine._execute_transition($"../IdleState" , {})
	actor.open_door()
