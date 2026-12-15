if (collision_point(mouse_x,mouse_y,oPlayButton,false,false)) {
	if(mouse_check_button_pressed(mb_left)){ //when being clicked
		isPressed = true; //remember that
		targetSize = shrinkAmount; //shrink a little
	}
	if(mouse_check_button_released(mb_left)){ //when being released
		if (isPressed) { //if pressed and mouse is over
			targetSize = growAmount; //grow bigger
			countDown = 20; //set a timer
			isPressed = false; //remember that
		}
	}
}

if(mouse_check_button_released(mb_left)){ //if released when not hovered over
	targetSize = 1; //return to normal size
	isPressed = false; //forget being pressed
}

if(countDown > 0){ //while timer should be going
	countDown -= 1; //decrement
	if (countDown == 0) room_goto(rTutorialScreen); //when 0, go to tutorial room
}

image_xscale = lerp(image_xscale,targetSize,0.3); //lerp to shrink/grow size
image_yscale = lerp(image_yscale,targetSize,0.3);