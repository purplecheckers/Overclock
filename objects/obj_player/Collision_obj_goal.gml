if !global.pause {
	audio_play_sound(snd_checkpoint, "1", false, global.sfx, 0, 1.2);
	global.pause = true;
	audio_stop_sound(snd_main_theme);
	audio_play_sound(snd_win_theme, "0", false, global.music);
	image_speed = 0;
	other.mask_index = spr_jane_null;
	other.image_speed = 0;
	instance_create_layer(29872, 814, "clover", obj_again);
	instance_create_layer(29872, 878, "clover", obj_menu);
};