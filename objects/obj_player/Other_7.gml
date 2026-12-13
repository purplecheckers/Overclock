if !global.pause {
	if sprite_index == spr_player_jump || sprite_index == spr_player_stop || sprite_index == spr_player_turn {
		image_speed = 0;
		image_index = -1;
	}
};
if sprite_index == spr_player_death {
	global.deaths++;
	x = checkpointx;
	y = checkpointy;
	hspd = 0;
	vspd = 0;
	currentspd = 0;
	turning = false;
	savedspd = 0;
	can_jump = false;
	coyote_clock = 0;
	jump_buffer_clock = 0;
	bounce = false;
	global.pause = false;
};