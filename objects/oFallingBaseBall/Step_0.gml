timer -= 1;
if (timer >= 0){
	y += 17.7647058824;	
}
if (timer == -1){
	instance_create_layer(0,0,"ImpactFrame",oImpactFramer);	
}
image_angle += 720/60