function ScrInOutEase(progress){
	var c1 = 1.70158;
	var c2 = c1 * 1.525;
	
	if (progress < 0.5) {
		return ((power(2*progress,2)*((c2+1)*2*progress-c2))/2);	
	}
	else{
		return ((power(2*progress-2,2)*((c2+1)*(progress*2-2)+c2)+2)/2);	
	}
}