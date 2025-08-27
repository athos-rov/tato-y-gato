extends Node

func motion_ctrl(body: CharacterBody3D,up, down, left, right, speed: float):
	body.velocity.x = GLOBAL.get_axis(up, down, left, right).x * speed;
	body.velocity.z = GLOBAL.get_axis(up, down, left, right).y * -speed;
	body.move_and_slide();
