keyLeft  = keyboard_check(vk_left) || keyboard_check(ord("A"));
keyRight = keyboard_check(vk_right)|| keyboard_check(ord("D"));
keyDown  = keyboard_check(vk_down) || keyboard_check(ord("S"));
keyUp    = keyboard_check(vk_up)   || keyboard_check(ord("W"));

var _hor_input = keyRight - keyLeft;
var _ver_input = keyDown - keyUp;
var _length    = point_distance(0,0,_hor_input,_ver_input)

if (_length != 0) {
	_hor_input /= _length;
	_ver_input /= _length;
}

show_debug_message("X Speed: "+string(xSpd)+ ", Y Speed: "+ string(ySpd)+ ", Vector Speed: "+string(sqrt(sqr(xSpd)+sqr(ySpd))));

//x += _hor_input * 4;
//y += _ver_input * 4;


function get_movement_speed(_current_spd, _input) {
    var _rate = (_input != 0) ? acceleration : deceleration;
    return lerp(_current_spd, MAX_SPEED * _input, _rate * delta_time / 1000000);
}

xSpd = get_movement_speed(xSpd, _hor_input);
ySpd = get_movement_speed(ySpd, _ver_input);


if (_hor_input != 0 or _ver_input != 0) {
	sprite_index = spr_player_run;
}

else {
	sprite_index = spr_player_idle;
}

if (_hor_input != 0) image_xscale = sign(_hor_input);
depth = -bbox_bottom;
move_and_collide(xSpd, ySpd,collision_array);