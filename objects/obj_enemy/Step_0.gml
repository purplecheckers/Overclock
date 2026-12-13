if sprite_index == spr_enemy_walk {
	// Gravity
	if !place_meeting(x, y + 1, obj_enemywall) {
		vspd += _gravity;
	};
	
	// Collisions
	if place_meeting(x + move * image_xscale, y, obj_enemywall) {
		x += move * image_xscale;
		while place_meeting(x, y, obj_enemywall) {
			x -= image_xscale;
		};
		image_xscale *= -1;
	} else {
		x += move * image_xscale;
	};
	if place_meeting(x, y + vspd, obj_wall) {
		y += vspd;
		while place_meeting(x, y, obj_wall) {
			y -= sign(vspd);
		};
		vspd = 0;
	} else {
		y += vspd;
	};
} else {
	image_alpha -= 0.5;
	if image_alpha <= 0 {
		instance_destroy();
	}
}