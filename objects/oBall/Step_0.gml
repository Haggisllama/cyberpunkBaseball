if(x < 0 or x > 854){
	angle = -angle;	
}

arrow.x = x;
arrow.y = y;
guideline.x = x;
guideline.y = y;

if(keyboard_check(ord("A"))){
	angle+=0.5;	
}
else if (keyboard_check(ord("D"))){
	angle-=0.5;	
}
angle = clamp(angle,-maxAngle,maxAngle);

arrow.image_angle = angle;
image_angle += 720/60;

x += mvSpeed*cos(degtorad(angle+90));

global.baseBallAngle = angle;
whoosh.x = x;

timer--;
if(timer == 0){
	room_goto(rVictoryScreen);	
}