if !global.pause {
	if place_meeting(x, y + 1, obj_wall) && sprite_index != spr_player_death {
		image_index = 0;
		image_speed = 1;
		global.pause = true;
		sprite_index = spr_player_death;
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
};