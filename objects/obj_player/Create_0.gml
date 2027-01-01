// region
MAX_SPEED = 3;
ySpd = 0;
acceleration = 5;
deceleration = 7;
xSpd = 0;

hp = 3

is_attacking = false;
facing = 1; // 1 = right, -1 = left

attack_damage = 1;
attack_has_hit = false;

// Attack hitbox dimensions
attack_range = 32;
attack_height = 24;

collision_array = [
	obj_collider_parent,
	layer_tilemap_get_id("Collision")
]

//if (debug_mode) draw_enable_drawevent(true);
//else draw_enable_drawevent(false);