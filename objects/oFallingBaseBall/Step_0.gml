timer -= 1;
if (timer >= 0 || !success){
	y += 17.7647058824;	
}
if (timer == -1 && success){
	instance_create_layer(0,0,"ImpactFrame",oImpactFramer);	
}
else if (timer = -30 && !success){
	room_goto(rGameOver);
}
image_angle += 720/60