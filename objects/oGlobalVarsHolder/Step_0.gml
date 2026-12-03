if(global.roomTransitionTimer > 0) {
	global.roomTransitionTimer -= 1;	
}
if(keyboard_check_pressed(vk_lshift)){
	room_goto(rMenu);	
}