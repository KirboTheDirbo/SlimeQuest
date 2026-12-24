function instance_find_centre(_inst){
	return {
		x: mean(_inst.bbox_right, _inst.bbox_left),
		y: mean(_inst.bbox_top, _inst.bbox_bottom),
	}
} //W pixelated pope :)

var _pos = instance_find_centre(target_entrance)

obj_player.x = _pos.x
obj_player.y = _pos.y
instance_destroy()