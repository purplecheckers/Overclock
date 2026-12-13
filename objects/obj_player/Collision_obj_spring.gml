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
	if !audio_is_playing(snd_boost) {
		audio_play_sound(snd_boost, "1", false, global.sfx, 0, random_range(0.9, 1.1));
	};
};