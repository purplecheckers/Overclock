if !global.pause {
	if other.sprite_index == spr_flagpole_idle {
		checkpointx = other.x;
		checkpointy = other.y;
		other.sprite_index = spr_checkpoint;
	};
};