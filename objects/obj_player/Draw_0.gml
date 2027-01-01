draw_self();

if (is_attacking && image_index >= 2 && image_index < 3) {

    var _x1 = min(
        x + facing * 10,
        x + facing * attack_range
    );

    var _x2 = max(
        x + facing * 10,
        x + facing * attack_range
    );

    draw_set_alpha(0.4);
    draw_set_color(c_red);

    draw_rectangle(
        _x1,
        y - attack_height,
        _x2,
        y + attack_height,
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}