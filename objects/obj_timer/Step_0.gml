if !global.pause {
	var _dt = delta_time / game_get_speed(gamespeed_microseconds);
	milliseconds += 1 * _dt;
	if milliseconds >= 60 {
		seconds++;
		milliseconds = 0;
	};
	if seconds >= 60 {
		mins++;
		seconds = 0;
	};
}