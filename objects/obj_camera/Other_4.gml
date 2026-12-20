view_enabled = true;
view_visible[0] = true;
camera_set_view_size(view_camera[0], camWidth,camHeight)

if instance_exists(obj_player){
	follow = obj_player;

	xTo = x;
	yTo = y;

	x = follow.x;
	y = follow.y;
}

else {
	follow = noone	
}