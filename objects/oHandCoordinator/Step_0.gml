if (flag == false){
	progress = clamp(progress-0.0075,minProgressVal,1);
}
else if(time > 60) {
	progress = clamp(progress-0.03*extraMult,minProgressVal,1);	
}

if(keyboard_check_pressed(vk_space) && !flag){
	progress = clamp(progress+0.10,minProgressVal,1);
	playerTimerPause = false;
}

if (!playerTimerPause){
	playerTimer--;	
}

if (playerTimer == 0 && !flag){
	flag = true;
	extraMult = 2;
	ball = instance_create_layer(426.99,0,"Instances",oFallingBaseBall);
	ball.success = false;
}


if(progress == 0.5){
	show_debug_message("Bat x = " + string(bat.x+80*cos(degtorad(bat.image_angle+90))) + " Bat y = " + string(bat.y-80*sin(degtorad(bat.image_angle+90))));
}

time++;

angleRelToPlayer = 90-ScrInOutEase(progress)*120;
if(progress = 1){
	if (flag == false) {
	time = 0;
	flag = true;
	bat.image_speed = 1;
	hazard = instance_create_layer(426.99,20,"Instances",oHazardSign);
	}
}

if(time == 60 && flag == true){
	instance_create_layer(426.99,0,"Instances",oFallingBaseBall);
	minProgressVal = 0.5;
	if(hazard != pointer_null){
		instance_destroy(hazard);	
	}
}


// calculating position of hands and bat based on angle in swing

bat.image_angle = -90+angleRelToPlayer;
batx = playerX + cos(degtorad(angleRelToPlayer))*lengthOutOfPlayer;
baty = playerY - sin(degtorad(angleRelToPlayer))*lengthOutOfPlayer;
bat.x = batx;
bat.y = baty;
hand1.x = batx;
hand1.y = baty;
hand2.x = batx + 16*(cos(degtorad(bat.image_angle+90)));
hand2.y = baty - 16*(sin(degtorad(bat.image_angle+90)));