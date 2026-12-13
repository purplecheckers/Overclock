audio_play_sound(snd_hover, "1", false, global.sfx, 0, random_range(0.9, 1.1));
image_blend = c_aqua;
if mouse_check_button(mb_left) {
	image_blend = c_yellow;
};