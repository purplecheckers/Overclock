// Setup
var leftKey = keyboard_check(ord("A"));
var rightKey = keyboard_check(ord("D"));
var jumpKeyPressed = keyboard_check_pressed(vk_space);
var jumpKeyReleased = keyboard_check_released(vk_space);
if place_meeting(x, y + 1, obj_wall) {
	vspd = 0;
	can_jump = true;
	coyote_clock = -1;
	if jump_buffer_clock == -1 {
		jump_buffer_clock = 0;
	}
};

// Movement
hspd = rightKey - leftKey;
if hspd != 0 {
	image_xscale = hspd;
	sprite_index = spr_player_run;
	if currentspd == 0 {
		currentspd = minspd;
	} else if currentspd < maxspd {
		currentspd += acceleration;
		if currentspd < minspd {
			currentspd = minspd;
		};
	};
} else {
	sprite_index = spr_player_idle;
	if currentspd > 1 {
		currentspd -= deceleration;
	} else {
		currentspd = 0;
	}
};

if jumpKeyPressed && can_jump {
	vspd = jump;
	can_jump = false;
	coyote_clock = -2;
	jump_buffer_clock = 0;
} else if jumpKeyPressed && !can_jump && jump_buffer_clock != -1 {
	jump_buffer_clock = jump_buffer;
};
if jump_buffer_clock > 0 {
	jump_buffer_clock--;
	if jump_buffer_clock == 0 && place_meeting(x, y + 1, obj_wall) {
		vspd = jump;
		can_jump = false;
		coyote_clock = -2;
		jump_buffer_clock = -1;
	};
};
if jumpKeyReleased && sign(vspd) == -1 {
	vspd = 0;
};

// Gravity
if !place_meeting(x, y + 1, obj_wall) {
	if coyote_clock  > 0 {
		coyote_clock--;
	} else if coyote_clock == 0 {
		can_jump = false;
		coyote_clock = -2;
	};
	if coyote_clock == -1 {
		coyote_clock = coyote_time;
		can_jump = true;
	};
	
	vspd += _gravity;
	sprite_index = spr_player_jump;
};

// Collisions
if place_meeting(x + currentspd * image_xscale, y, obj_wall) {
	x += currentspd * image_xscale;
	while place_meeting(x, y, obj_wall) {
		x -= sign(image_xscale);
	};
} else {
	x += currentspd * image_xscale;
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