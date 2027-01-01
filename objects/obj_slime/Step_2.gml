var _hor = clamp(target_x - x, -1, 1);
var _ver = clamp(target_y - y, -1, 1);

if (hp <= 0) state = ENEMY_STATES.DEAD;

if (accel_time == accel_duration) {
		accel_time = 0
		accel_duration = 0
		state = ENEMY_STATES.IDLE
}

switch (state) {
	case ENEMY_STATES.FOLLOW:
	case ENEMY_STATES.WANDER:
	var channel = animcurve_get_channel(curve_slime_jump,"curve1");
	percent += 1/game_get_speed(gamespeed_fps);
	
	
	if (percent = 1) percent -= 1;
	
	move_speed = animcurve_channel_evaluate(channel,percent);
	sprite_index = spr_slime_jumping;
	//image_index = 0;

	attack_has_hit = false;
	is_attacking = false;
	break;
	case ENEMY_STATES.IDLE:
	sprite_index = spr_slime_idle;
	move_speed = 0;
	break;
	case ENEMY_STATES.DEAD:
	move_speed = 0;
	sprite_index = spr_slime_death;
}

show_debug_message(state)

//show_debug_message("Health = "+string(hp))


depth = -bbox_bottom;

if (hp > 0){

	if (_hor != 0) image_xscale = sign(_hor);
	move_and_collide(_hor * move_speed,_ver * move_speed,collision_array);
}

