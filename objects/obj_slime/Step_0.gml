// attack stuff
if (sprite_index == spr_slime_jumping) {

    // Detect the attack frame
    if (floor(image_index) == 5) {

        is_attacking = true;

        
        if (!attack_has_hit) {
			
			//show_debug_message("Attacking player")

            var _player = collision_circle(
                x,
                y,
                attack_radius,
                obj_player,
                true,
                true
            );

            // Damage player if inside attack radius
            if (_player != noone) {
				///show_debug_message("attack successful")

                _player.hp -= attack_damage;

                attack_has_hit = true;
            }
        }
    }
    else {
        is_attacking = false;
    }

    // Reset attack when a new jump animation starts
    if (image_index < 1) {
        attack_has_hit = false;
    }
}
else {

    is_attacking = false;
    attack_has_hit = false;
}