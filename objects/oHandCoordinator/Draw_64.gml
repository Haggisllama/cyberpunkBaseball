if (flag == false){ 
	draw_healthbar(288,416,272,352,100*progress,c_black,c_red,c_lime,2,true,false);
	draw_set_colour(c_white);
	textVal = round(1000*playerTimer/60)/1000;
	drawString = string(textVal);
	if (textVal%1 == 0){
		drawString = drawString + ".00";
	}
	else if (string_length(drawString) == 3){
		drawString = drawString + "0";	
	}
	draw_text(427,60,drawString);
}