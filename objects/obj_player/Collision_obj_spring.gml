if !global.pause {
	can_jump = false;
	vspd = other.jump_boost;
	other.image_index = 1;
	other.image_speed = 1;
	if currentspd <= maxspd - other.speed_boost {
		currentspd += other.speed_boost;
	};
	if turning {
		currentspd = savedspd;
		savedspd = 0;
		turning = false;
	};
	y += vspd;
};