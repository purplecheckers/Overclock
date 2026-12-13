if !global.pause && other.sprite_index == spr_enemy_walk {
	if place_meeting(x, y + 1, obj_wall) && sprite_index != spr_player_death {
		audio_play_sound(snd_death, "1", false, global.sfx, 0, random_range(0.9, 1.1));
		image_index = 0;
		image_speed = 1;
		global.pause = true;
		sprite_index = spr_player_death;
	} else {
		audio_play_sound(snd_enemy, "1", false, global.sfx, 0, random_range(0.9, 1.1));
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
		other.sprite_index = spr_enemy_death;
	}
};