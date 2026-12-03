y += global.baseBallSpeed*sin(degtorad(-global.baseBallAngle+90));
if (y > 480){
	instance_destroy(self);	
}