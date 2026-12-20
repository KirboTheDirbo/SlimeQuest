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

keyLeft  = keyboard_check(vk_left) || keyboard_check(ord("A"));
keyRight = keyboard_check(vk_right)|| keyboard_check(ord("D"));
keyDown  = keyboard_check(vk_down) || keyboard_check(ord("S"));
keyUp    = keyboard_check(vk_up)   || keyboard_check(ord("W"));