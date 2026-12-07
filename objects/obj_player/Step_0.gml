// Setup
var leftKey = keyboard_check(ord("A"));
var rightKey = keyboard_check(ord("D"));
var jumpKeyPressed = keyboard_check_pressed(vk_space);
var jumpKeyReleased = keyboard_check_released(vk_space);
if place_meeting(x, y + 1, obj_wall) {
	vspd = 0;
	can_jump = true;
	coyote_clock = -1;
};

// Movement
hspd = rightKey - leftKey;
if hspd != 0 {
	image_xscale = hspd;
	sprite_index = spr_player_run;
} else {
	sprite_index = spr_player_idle;
};
if jumpKeyPressed && can_jump {
	vspd += jump;
	can_jump = false;
	coyote_clock = -2;
};
if jumpKeyReleased && sign(vspd) == -1 {
	vspd = 0;
}

// Gravity
if !place_meeting(x, y + 1, obj_wall) {
	if coyote_clock  > 0 {
		coyote_clock--;
	} else if coyote_clock == 0 {
		can_jump = false;
		coyote_clock = -2;
	}
	if coyote_clock == -1 {
		coyote_clock = coyote_time;
		can_jump = true;
	};
	
	vspd += _gravity;
	sprite_index = spr_player_jump;
};

// Collisions
if place_meeting(x + movespd * hspd, y, obj_wall) {
	x += movespd * hspd;
	while place_meeting(x, y, obj_wall) {
		x -= sign(hspd);
	};
} else {
	x += movespd * hspd;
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