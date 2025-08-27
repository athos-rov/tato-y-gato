extends Node

var clow_inputs = {
	UP = "clown_up",
	DOWN = "clown_down",
	LEFT = "clown_left",
	RIGHT = "clown_right",
	JUMP = "clown_jump",
	DASH = "clown_dash",
}
var balloon_inputs = {
	LEFT_UP = "balloon_left_up",
	LEFT_DOWN = "balloon_left_down",
	RIGHT_UP = "balloon_right_up",
	RIGHT_DOWN = "balloon_right_down",
	TOGGLE_FORM = "balloon_toggle_form",
}
#Funcion para retornar la direccion pulsada
var axis : Vector2;
func get_axis(up, down, left, right) -> Vector2:
	#Pasa a 1 si se pulsa una de las acciones, al restarse queda -1 o 1, o 0 si no se toca nda
	axis.x = int(Input.is_action_pressed(right)) - int(Input.is_action_pressed(left));
	axis.y = int(Input.is_action_pressed(up)) - int(Input.is_action_pressed(down));
	return axis.normalized();

func rotation_ctrl(body,up, down, left, right):
	var move_input := GLOBAL.get_axis(up, down, left, right);
	if move_input.length() > 0:
		var direction := Vector3(move_input.x, 0, -move_input.y).normalized();
		var target_rotation = atan2(direction.x, direction.z);
		
		body.rotation.y = lerp_angle(body.rotation.y,target_rotation, .32 );

func motion_ctrl(body: CharacterBody3D,up, down, left, right, speed: float):
	body.velocity.x = GLOBAL.get_axis(up, down, left, right).x * speed;
	body.velocity.z = GLOBAL.get_axis(up, down, left, right).y * -speed;
	body.move_and_slide();
	rotation_ctrl(body,up, down, left, right);
	
