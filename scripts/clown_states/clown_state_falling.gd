extends ClownStateGravityBase

func on_physics_process(delta):
	GLOBAL.motion_ctrl(clown, GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT,controlled_node.speed );	
	if GLOBAL.get_axis(GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT) and clown.is_on_floor():
		state_machine.change_to( ClownStatesNames.RUNNING);
	elif clown.velocity.y >= 0 and clown.is_on_floor(): 
		state_machine.change_to(ClownStatesNames.IDLE)
	
	handle_gravity(delta)
