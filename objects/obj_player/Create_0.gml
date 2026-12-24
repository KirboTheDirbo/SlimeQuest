// region
MAX_SPEED = 3;
ySpd = 0;
acceleration = 5;
deceleration = 7;
xSpd = 0;



collision_array = [
	obj_collider_parent,
	layer_tilemap_get_id("Collision")
]

//if (debug_mode) draw_enable_drawevent(true);
//else draw_enable_drawevent(false);