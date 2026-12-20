


if (instance_exists(obj_player) and distance_to_object(obj_player) < distance_to_player) {
	state = ENEMY_STATES.FOLLOW;
	sprite_index = spr_slime_jumping;
	target_x = obj_player.x;
	target_y = obj_player.y;
	alarm[0] = game_get_speed(gamespeed_fps) / 5;
}

else{
	state = irandom_range(0,1)
}

switch (state){
	case ENEMY_STATES.IDLE:
	sprite_index = spr_slime_idle;
	break;
	case ENEMY_STATES.WANDER:
	sprite_index = spr_slime_jumping;
	target_x = random_range(xstart - 100, xstart + 100);
	target_y = random_range(ystart - 100, ystart + 100);
	break;		
}

alarm[0] = floor((game_get_speed(gamespeed_fps) + irandom_range(-6,6))/ 2);