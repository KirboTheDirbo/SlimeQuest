if (!instance_exists(obj_transition_manager) && instance_exists(obj_player) && position_meeting(obj_player.x,obj_player.y,id)) {
	instance_create_depth(0,0,0,obj_transition_manager, {target_room,target_entrance})
}