extends State
func enter(_msg: Dictionary = {}) -> void:
	actor.timer.wait_time = 20.0
	actor.timer.start()
	actor.rev.play()
	print(name)
	actor.ambience_run()
func physics_update(_delta: float) -> void:
	if actor.is_attack:
		return
	if actor.player == null:
		actor.ambience_def()
		state_machine._execute_transition($"../IdleState" , {})
		return
	if actor.timer.time_left == 0:
		actor.ambience_def()
		state_machine._execute_transition($"../IdleState" , {})
	
	if actor.can_see_player():
		actor.timer.stop()
		actor.timer.wait_time = 20.0
	elif GameManager.is_hide:
		actor.ambience_def()
		state_machine._execute_transition($"../IdleState" , {})
	
	actor.nav.target_position = actor.player.global_position
	actor.move_to_target(actor.chase_sp)
	#actor.rotate_to_target(actor.player.global_position, _delta)
	
	
	actor.open_door()
	actor.attack()
