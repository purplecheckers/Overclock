// Setup
var leftKey = keyboard_check(ord("A"));
var rightKey = keyboard_check(ord("D"));
var jumpKeyPressed = keyboard_check_pressed(vk_space);
var jumpKeyReleased = keyboard_check_released(vk_space);
if place_meeting(x, y + 1, obj_wall) {
	vspd = 0;
};

// Movement
hspd = rightKey - leftKey;
if hspd != 0 {
	image_xscale = hspd;
	sprite_index = spr_player_run;
} else {
	sprite_index = spr_player_idle;
};
if jumpKeyPressed && place_meeting(x, y + 1, obj_wall) {
	vspd += jump;
};
if jumpKeyReleased && sign(vspd) == -1 {
	vspd = 0;
}

// Gravity
if !place_meeting(x, y + 1, obj_wall) {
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