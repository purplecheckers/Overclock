if !global.pause {
	if !audio_is_playing(snd_boost_1) {
		audio_play_sound(snd_boost_1, "1", false, global.sfx, 0, random_range(0.9, 1.1));
	};
	if currentspd <= maxspd - other.speed_boost {
		currentspd += other.speed_boost;
	};
};