audio_stop_all();
font_enable_effects(ft_audio_nugget, true, {
	outlineEnable: true,
    outlineDistance: 2,
    outlineColour: c_blue
});
if room == rm_game {
	audio_play_sound(snd_main_theme, "0", true, global.music);
} else {
	audio_play_sound(snd_menu_theme, "0", true, global.music);
}
global.pause = false;
global.deaths = 0;
mins = 0;
seconds = 0;
milliseconds = 0;