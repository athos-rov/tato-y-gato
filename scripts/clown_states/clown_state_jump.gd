extends ClownStateGravityBase

@onready var CoyoteTime = $"../../CoyoteTime";

@export var jump_force = 3;

func on_physics_process(delta: float) -> void:
	GLOBAL.motion_ctrl(clown, GLOBAL.clow_inputs.UP,GLOBAL.clow_inputs.DOWN,GLOBAL.clow_inputs.LEFT,GLOBAL.clow_inputs.RIGHT,controlled_node.speed );
	
	if (clown.is_on_floor() and clown.velocity.y >= 0 or CoyoteTime.is_colliding()):
		clown.velocity.y += jump_force;
	elif clown.velocity.y > 0: 
		state_machine.change_to(ClownStatesNames.FALLING);
	handle_gravity(delta);
	clown.move_and_slide()
