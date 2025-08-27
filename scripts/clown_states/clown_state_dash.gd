extends ClownStateNoGravityBase

@export var dash_force:float = 12;
@export var dash_duration:float = 0.3;
@export var dash_cooldown:float = 2;

var can_dash = true;
var do_dash = false;

func on_physics_process(delta: float) -> void:
	if can_dash:
		on_dashing()
	
	if do_dash:
		dash();


func dash():
	var dash_direction = clown.transform.basis.z.normalized();
	clown.velocity = dash_direction * dash_force;
	clown.move_and_slide();

func on_dashing():
	can_dash = false;
	do_dash = true;
	
	await get_tree().create_timer(dash_duration).timeout;
	
	do_dash = false;
	
	await get_tree().create_timer(dash_cooldown).timeout;
	
	can_dash = true;
	
