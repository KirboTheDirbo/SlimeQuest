display_reset(0, true);

camWidth = 320;
camHeight = 180;

var _max_w_scale = display_get_width() / camWidth;
var _max_h_scale = display_get_height()/ camHeight;

if (frac(_max_h_scale) == 0) {
	_max_h_scale--;	
}

window_scale = floor(min(_max_h_scale,_max_w_scale));
window_set_size(camWidth * window_scale, camHeight * window_scale);
window_center();

surface_resize(application_surface, camWidth * window_scale, camHeight * window_scale);
display_set_gui_size(camWidth,camHeight)
room_goto_next();