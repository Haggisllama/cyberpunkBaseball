timer -= 1; //Keeping track of every couple frames
if (timer < 1){ //If enough time has passed
	if (amountRevealed < string_length(textArray[currentLine]))	{
		amountRevealed += 1; //reveal another letter
		timer = 2;
	}
}
if (mouse_check_button_pressed(mb_left)){ //If the player clicks
	if(amountRevealed < string_length(textArray[currentLine])){ //skip to end of line
		amountRevealed = string_length(textArray[currentLine]);
	}
	else{
		if(currentLine < lastLine && extraTimer < 0){ //go to next time
			currentLine += 1;
			flag = true;
			amountRevealed = 0;
		}
		else if(extraTimer < 0){ //Or begin transition to next room
			global.roomTransitionTimer = global.roomTimerReferenceVal;
		}
	}
}

extraTimer -= 1; //keep track of time

if (flag && amountRevealed == string_length(textArray[currentLine])){ 
	extraTimer = 10; //when the line finishes for the first time, dont allow going to next line for 10 frames
	flag = false;
}

drawString = ""; //reinitialise the string that's being drawn to screen

for (i = 1; i <= amountRevealed; i++){ //reveal the correct amount of characters
	drawString += string_char_at(textArray[currentLine],i);	
}

if (global.roomTransitionTimer = 0) { //finish transition to next room.
	room_goto(rMenu);
}