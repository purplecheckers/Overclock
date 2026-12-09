if place_meeting(x, y + 1, obj_wall) {
	x = checkpointx;
	y = checkpointy;
	hspd = 0;
	vspd = 0;
	currentspd = 0;
	turning = false;
	savedspd = 0;
	can_jump = false;
	coyote_clock = 0;
	jump_buffer_clock = 0;
	bounce = false;
} else {
	can_jump = false;
	vspd = other.jump_boost;
	if currentspd <= maxspd - other.speed_boost {
		currentspd += other.speed_boost;
	};
	if turning {
		currentspd = savedspd;
		savedspd = 0;
		turning = false;
	};
	y += vspd;
	instance_destroy(other);
}