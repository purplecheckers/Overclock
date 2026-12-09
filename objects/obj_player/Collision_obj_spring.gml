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