if (follow != noone){
	xTo = follow.x
	yTo = follow.y
}


x = lerp(x,xTo, 3.5 * delta_time/1000000)
y = lerp(y,yTo, 3.5 * delta_time/1000000 )

camera_set_view_pos(view_camera[0], x - (camWidth / 2), y - (camHeight / 2))