if (flag == false){ //if ending sequence not achieved
	progress = clamp(progress-0.0075,minProgressVal,1); //move backwards slower
}
else if(time > 60) { //otherwise
	progress = clamp(progress-0.03*extraMult,minProgressVal,1);	//swing bat fast
}

if(keyboard_check_pressed(vk_space) && !flag){ //if ending sequence not achieved and spacebar pressed
	progress = clamp(progress+0.10,minProgressVal,1); //move progress a bit
	playerTimerPause = false; //unpause timer
}

if (!playerTimerPause){ //if timer unpaused
	playerTimer--; //reduce timer
}

if (playerTimer == 0 && !flag){ //if end sequence not complete and timer = 0
	flag = true; //do a bunch of stuff that just means the player fails
	extraMult = 2;
	ball = instance_create_layer(426.99,0,"Instances",oFallingBaseBall);
	ball.success = false;
}


if(progress == 0.5){ //debug line left in
	show_debug_message("Bat x = " + string(bat.x+80*cos(degtorad(bat.image_angle+90))) + " Bat y = " + string(bat.y-80*sin(degtorad(bat.image_angle+90))));
}

time++; //increment timer

angleRelToPlayer = 90-ScrInOutEase(progress)*120; //calculate angle of bat
if(progress = 1){ //if completed minigame
	if (flag == false) { //and ending hasnt already happened
	time = 0; //set timer
	flag = true; //remember ending has happened
	bat.image_speed = 1; //allow bat animation
	hazard = instance_create_layer(426.99,20,"Instances",oHazardSign); //create hazard sign
	}
}

if(time == 60 && flag == true){ //after a second
	instance_create_layer(426.99,0,"Instances",oFallingBaseBall); //spawn the falling baseball
	minProgressVal = 0.5; //clamp the bat's progress
	if(hazard != pointer_null){ //if hazard exists
		instance_destroy(hazard); //destroy it
	}
}


// calculating position of hands and bat based on angle in swing

bat.image_angle = -90+angleRelToPlayer; //some trigonometry
batx = playerX + cos(degtorad(angleRelToPlayer))*lengthOutOfPlayer;
baty = playerY - sin(degtorad(angleRelToPlayer))*lengthOutOfPlayer;
bat.x = batx;
bat.y = baty;
hand1.x = batx;
hand1.y = baty;
hand2.x = batx + 16*(cos(degtorad(bat.image_angle+90)));
hand2.y = baty - 16*(sin(degtorad(bat.image_angle+90)));