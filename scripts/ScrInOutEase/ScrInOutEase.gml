function ScrInOutEase(progress){
	if (progress < 0.5){
		return 8*power(progress,4);	
	}
	else {
		return 1-power(-2*progress+2,4)/2;	
	}
}