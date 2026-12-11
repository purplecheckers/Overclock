if !global.pause {
	// Setup
	var leftKey = keyboard_check(ord("A"));
	var rightKey = keyboard_check(ord("D"));
	var jumpKeyPressed = keyboard_check_pressed(vk_space);
	var jumpKeyReleased = keyboard_check_released(vk_space);
	if place_meeting(x, y + 1, obj_wall) {
		image_speed = 1;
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
		if image_xscale != hspd && currentspd != 0 {
			turning = true;
			if savedspd = 0 {
				savedspd = currentspd;
			};
		};
		if place_meeting(x, y + 1, obj_wall) && !turning {
			sprite_index = spr_player_run;
		};
		if currentspd == 0 {
			currentspd = minspd;
		} else if currentspd < maxspd {
			if !turning {
				currentspd += acceleration;
				if currentspd < minspd {
					currentspd = minspd;
				};
			} else {
				if place_meeting(x, y + 1, obj_wall) && sprite_index != spr_player_turn {
					image_index = 0;
					sprite_index = spr_player_turn;
				};
				if currentspd > savedspd * -1 {
					currentspd -= deceleration * 2;
				} else {
					currentspd = savedspd * -1;
				};
				if currentspd < 1 && place_meeting(x, y + 1, obj_wall) {
					currentspd = savedspd;
					savedspd = 0;
					turning = false;
				};
			};
		};
		image_xscale = hspd;
	} else {
		turning = false;
		if place_meeting(x, y + 1, obj_wall) && currentspd <= 1 {
			sprite_index = spr_player_idle;
		};
		if currentspd > 1 {
			if place_meeting(x, y + 1, obj_wall) && sprite_index != spr_player_stop {
				image_index = 0;
				sprite_index = spr_player_stop;
			};
			if currentspd < maxspd + 1 {
				currentspd -= deceleration;
			};
			currentspd -= deceleration;
		} else {
			currentspd = 0;
		};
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
		if sprite_index != spr_player_jump {
			image_index = 0;
			sprite_index = spr_player_jump;
		};
	};
	
	// Collisions
	if !turning {
		if place_meeting(x + currentspd * image_xscale, y, obj_wall) {
			x += currentspd * image_xscale;
			while place_meeting(x, y, obj_wall) {
				x -= image_xscale;
			};
		} else {
			x += currentspd * image_xscale;
		};
	} else {
		if place_meeting(x + currentspd * image_xscale * -1, y, obj_wall) {
			x -= currentspd * image_xscale;
			while place_meeting(x, y, obj_wall) {
				if sign(currentspd) == -1 {
					x += image_xscale * -1;
				} else {
					x -= image_xscale * -1;
				}
			};
		} else {
			x -= currentspd * image_xscale;
		};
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
};