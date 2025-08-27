class_name ClownStateBase extends StateBase

var clown:CharacterBody3D:
	set(value):
		controlled_node = value;
	get:
		return controlled_node
