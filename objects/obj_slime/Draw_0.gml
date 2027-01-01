
draw_self();


if (is_attacking) {

    
    draw_set_alpha(1);
    draw_set_color(c_red);

    draw_circle(
        x,
        y,
        attack_radius,
        false
    );

    

    // Reset drawing settings
    draw_set_alpha(1);
    draw_set_color(c_white);
}