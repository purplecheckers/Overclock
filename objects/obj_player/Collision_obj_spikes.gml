if !global.pause {
	if sprite_index != spr_player_death {
		audio_play_sound(snd_death, "1", false, global.sfx, 0, random_range(0.9, 1.1));
		image_index = 0;
		image_speed = 1;
		global.pause = true;
		sprite_index = spr_player_death;
	};
};