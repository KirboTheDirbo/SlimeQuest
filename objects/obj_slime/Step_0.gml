var _hor = clamp(target_x - x, -1, 1);
var _ver = clamp(target_y - y, -1, 1);

if (accel_time == accel_duration) {
		accel_time = 0
		accel_duration = 0
		state = ENEMY_STATES.IDLE
}

if (state != ENEMY_STATES.IDLE){
	var channel = animcurve_get_channel(curve_slime_jump,"curve1");
	percent += 1/game_get_speed(gamespeed_fps);
	show_debug_message("FPS = " + string(game_get_speed(gamespeed_fps)));
	show_debug_message("Percent = " + string(percent));
	
	if (percent = 1) percent -= 1;
	
	move_speed = animcurve_channel_evaluate(channel,percent);
	
	show_debug_message(move_speed);
}

depth = -bbox_bottom;

if (_hor != 0) image_xscale = sign(_hor);


move_and_collide(_hor * move_speed,_ver * move_speed,collision_array);