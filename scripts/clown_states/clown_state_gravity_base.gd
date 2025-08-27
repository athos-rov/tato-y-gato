class_name ClownStateGravityBase extends ClownStateBase

## Todo el codigo que genere gravedad
@export var gravity = 9.7;

func handle_gravity(delta: float) -> void:
	clown.velocity.y -= gravity * delta;
	if clown.is_on_floor() and clown.velocity.y < 0:
		clown.velocity.y = 0;
	clown.move_and_slide();
