if !global.pause {
	if sprite_index != spr_player_death {
		image_index = 0;
		image_speed = 1;
		global.pause = true;
		sprite_index = spr_player_death;
	};
};