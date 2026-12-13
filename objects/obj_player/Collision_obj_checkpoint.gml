if !global.pause {
	if other.sprite_index == spr_flagpole_idle {
		audio_play_sound(snd_checkpoint, "1", false, global.sfx, 0, random_range(0.9, 1.1));
		checkpointx = other.x;
		checkpointy = other.y;
		other.sprite_index = spr_checkpoint;
	};
};