if !global.pause {
	if currentspd <= maxspd - other.speed_boost {
		currentspd += other.speed_boost;
	} else {
		currentspd = maxspd;
	};
};