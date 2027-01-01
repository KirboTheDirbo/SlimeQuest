
// ---------------------------------
// 1. INPUT
// ---------------------------------

keyLeft  = keyboard_check(vk_left) || keyboard_check(ord("A"));
keyRight = keyboard_check(vk_right) || keyboard_check(ord("D"));
keyDown  = keyboard_check(vk_down) || keyboard_check(ord("S"));
keyUp    = keyboard_check(vk_up) || keyboard_check(ord("W"));

var _hor_input = keyRight - keyLeft;
var _ver_input = keyDown - keyUp;

var _length = point_distance(0, 0, _hor_input, _ver_input);

if (_length != 0) {
    _hor_input /= _length;
    _ver_input /= _length;
}


// ---------------------------------
// 2. FACING DIRECTION
// ---------------------------------

if (_hor_input != 0) {
    facing = sign(_hor_input);
}


// ---------------------------------
// 3. MOVEMENT
// ---------------------------------

function get_movement_speed(_current_spd, _input) {
    var _rate = (_input != 0) ? acceleration : deceleration;
    return lerp(_current_spd, MAX_SPEED * _input, _rate * delta_time / 1000000);
}

if (!is_attacking) {

    xSpd = get_movement_speed(xSpd, _hor_input);
    ySpd = get_movement_speed(ySpd, _ver_input);

} else {

    // Stop movement during attack
    xSpd = get_movement_speed(xSpd, _hor_input)/2;
    ySpd = get_movement_speed(ySpd, _ver_input)/2;
}


// ---------------------------------
// 4. ATTACK INPUT
// ---------------------------------

if (keyboard_check_pressed(ord("Z")) && !is_attacking) {

    is_attacking = true;
    attack_has_hit = false;

    sprite_index = spr_player_attack;
    image_index = 0;
    image_speed = 1;

}


// ---------------------------------
// 5. ANIMATION
// ---------------------------------

if (!is_attacking) {

    image_speed = 1;

    if (_hor_input != 0 || _ver_input != 0) {
        sprite_index = spr_player_run;
    }
    else {
        sprite_index = spr_player_idle;
    }

}

image_xscale = facing;


// ---------------------------------
// 6. MOVEMENT COLLISION
// ---------------------------------

move_and_collide(xSpd, ySpd, collision_array);


// ---------------------------------
// 7. COMBAT / HIT DETECTION
// ---------------------------------

if (is_attacking) {

    if (image_index >= 2 && image_index < 3) {

        if (!attack_has_hit) {

            var _hit_x1 = x + (facing * 10);
            var _hit_x2 = x + (facing * attack_range);

            var _hit_y1 = y - attack_height;
            var _hit_y2 = y + attack_height;

            // Ensure rectangle coordinates are ordered
            var _left = min(_hit_x1, _hit_x2);
            var _right = max(_hit_x1, _hit_x2);

            var _enemy = collision_rectangle(
                _left,
                _hit_y1,
                _right,
                _hit_y2,
                obj_slime,
                false,
                true
            );

            if (_enemy != noone and _enemy.hp > 0) {
                _enemy.hp -= attack_damage;
                attack_has_hit = true;
				_enemy.x += facing * 30
            }

        }
    }
}


// ---------------------------------
// 8. DEPTH
// ---------------------------------

depth = -bbox_bottom;
