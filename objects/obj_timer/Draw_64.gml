if room == rm_game {
	draw_set_font(ft_audio_nugget);
	draw_sprite_ext(spr_timer_holder, -1, 0, 16, 7, 1, 0, c_white, 1);
	draw_sprite_ext(spr_timer_holder, -1, 0, 64, 10, 1, 0, c_white, 1);
	draw_set_colour(c_aqua);
	if instance_exists(obj_player) {
		draw_text(10, 16, string(mins) + ":" + string(seconds) + "." + string(int64(milliseconds)));
		if !instance_exists(obj_again) {
			draw_text(10, 64, "Speed: " + string(obj_player.currentspd * sign(obj_player.currentspd)));
		} else {
			draw_text(10, 64, "Deaths: " + string(global.deaths));
		}
	};
};