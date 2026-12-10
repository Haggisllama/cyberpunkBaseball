y += global.baseBallSpeed*sin(degtorad(-global.baseBallAngle+90));
if (y > 512){
	instance_destroy(self);	
}