extends ClownStateGravityBase

func on_physics_process(delta):
	GLOBAL.motion_ctrl(clown, GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT,controlled_node.speed );
	handle_gravity(delta);
	
func on_input(event):
	if Input.is_action_just_pressed(GLOBAL.clow_inputs.JUMP):
		state_machine.change_to( ClownStatesNames.JUMP);
	elif Input.is_action_just_pressed(GLOBAL.clow_inputs.DASH):
		state_machine.change_to( ClownStatesNames.DASH);
	elif GLOBAL.get_axis(GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT) == Vector2(0,0):
		state_machine.change_to( ClownStatesNames.IDLE);
	elif not clown.is_on_floor():
		state_machine.change_to(ClownStatesNames.FALLING);
