


if (instance_exists(obj_player) and distance_to_object(obj_player) < distance_to_player) {
	state = ENEMY_STATES.FOLLOW;
	target_x = obj_player.x;
	target_y = obj_player.y;
	alarm[0] = game_get_speed(gamespeed_fps) / 5;
}

else{
	state = ENEMY_STATES.WANDER
	alarm[0] = game_get_speed(gamespeed_fps);
}

switch (state) {
	case ENEMY_STATES.WANDER:
	target_x = random_range(xstart - 100, xstart + 100);
	target_y = random_range(ystart - 100, ystart + 100);
	alarm[0] = game_get_speed(gamespeed_fps);
	break;
	case ENEMY_STATES.IDLE:
	target_x = 0;
	target_y = 0;
	alarm[0] = game_get_speed(gamespeed_fps) / 5 + irandom_range(-3,3);
	break;
	
}


show_debug_message("Current State = : "+ string(state))
show_debug_message("Distance from player: "+ string(distance_to_object(obj_player)))

