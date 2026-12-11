font_enable_effects(ft_audio_nugget, true, {
	outlineEnable: true,
    outlineDistance: 2,
    outlineColour: c_blue
});
audio_play_sound(snd_main_theme, "0", true);
global.pause = false;