class_name ClownStateNoGravityBase extends ClownStateBase

# Codigo para mantener sin gravedad

func fix_gravity():
	clown.velocity.y = 0;
