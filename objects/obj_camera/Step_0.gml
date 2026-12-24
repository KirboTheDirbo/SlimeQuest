if (follow != noone){
	xTo = follow.x
	yTo = follow.y
}


x = lerp(x,xTo, 3.5 * delta_time/1000000)
y = lerp(y,yTo, 3.5 * delta_time/1000000 )

var _halfW = camWidth / 2;
var _halfH = camHeight / 2;

x = clamp(x, _halfW, room_width - _halfW);
y = clamp(y, _halfH, room_height - _halfH);

camera_set_view_pos(view_camera[0], x - _halfW, y - _halfH);

show_debug_message("Camera Position: " + string(x) +"," + string(y))