// Gravity
if !place_meeting(x, y + 1, obj_wall) {
	vspd += _gravity;
};

// Collisions
if place_meeting(x + move * image_xscale, y, obj_wall) {
	x += move * image_xscale;
	while place_meeting(x, y, obj_wall) {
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