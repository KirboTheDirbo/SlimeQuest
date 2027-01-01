enum ENEMY_STATES {IDLE,WANDER,FOLLOW,DEAD};
state = ENEMY_STATES.IDLE;

collision_array = [layer_tilemap_get_id("Collision"), obj_collider_parent];
target_x = x;
target_y = y;

accel_time = 0;
accel_duration = 0.5; // Seconds to reach max speed

percent = 0
hp = 2
hit = false

attack_damage = 1
is_attacking = false
attack_has_hit = false

alarm[0] = floor((game_get_speed(gamespeed_fps) + irandom_range(-6,6)/ 3));
move_speed = 0