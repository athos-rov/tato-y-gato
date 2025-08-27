extends ClownStateGravityBase

func on_physics_process(delta):
	handle_gravity(delta);

func start():
	clown.velocity.x = 0;
	clown.velocity.z = 0;

func on_input(event):
	if GLOBAL.get_axis(GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT):
		state_machine.change_to( ClownStatesNames.RUNNING);
	elif Input.is_action_just_pressed(GLOBAL.clow_inputs.JUMP):
		state_machine.change_to( ClownStatesNames.JUMP);
	elif Input.is_action_just_pressed(GLOBAL.clow_inputs.DASH):
		state_machine.change_to( ClownStatesNames.DASH);
	elif not clown.is_on_floor() :
		state_machine.change_to(ClownStatesNames.FALLING);
