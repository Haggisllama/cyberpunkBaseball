draw_set_colour(c_white)
timeLeftSeconds = round(timer*100/60)/100+0.001;
timeText = ""; 
if(timeLeftSeconds >= 10) {
	for(var i = 1; i <= 5; i++){
		timeText = timeText + string_char_at(string(timeLeftSeconds),i);	
	}
}
else{
	for(var i = 1; i <= 4; i++){
		timeText = timeText + string_char_at(string(timeLeftSeconds),i);
	}
	if((timeLeftSeconds-timeLeftSeconds%1)%2 == 0){
		draw_set_colour(c_red);	
	}
	else{
		draw_set_colour(c_white);	
	}
}
draw_set_halign(fa_center);
draw_text(854/2,50,timeText);