timeBetweenWaves--; //increment time

if(timeBetweenWaves == 0){ //if enough time has passed
	waveType = irandom(3); //choose a wave type to spawn
	show_debug_message(waveType); //debug
	
	switch(waveType){ //depending on the wavetype
		case waveTypes.GRATER: //spawn enemies every 2 slots offset by a random amount
			offset = irandom(1);
			for(var i = offset;i < array_length(spawnArray); i+=2){
				instance_create_layer(spawnArray[i],-32,"Enemies",oEnemy);	
			}
			break;
		case waveTypes.TWOWALL: //spawn 2 walls of 3 enemies
			offsetone = irandom(9);
			offsettwo = irandom(9);
			while(abs(offsettwo-offsetone) < 3){
				offsettwo = irandom(9);	
			}
			for(var i = offsetone; i < offsetone+3; i++){
				instance_create_layer(spawnArray[i],-32,"Enemies",oEnemy);
			}
			for(var i = offsettwo; i < offsettwo+3; i++){
				instance_create_layer(spawnArray[i],-32,"Enemies",oEnemy);
			}
			break;
		case waveTypes.RANDOMDIST: //spawn 5 random enemies
			var tempArray = [];
			tempArray[0] = irandom(12);
			while(array_length(tempArray) <6){
				var addcandidate = -1;
				while(!(addcandidate >= 0 || array_contains(tempArray,addcandidate))){
					addcandidate = irandom(12);
				}
				tempArray[array_length(tempArray)] = addcandidate;
			}
			show_debug_message("spawn array = " + string(tempArray));
			for(var i = 0; i < array_length(tempArray);i++){
				instance_create_layer(spawnArray[tempArray[i]],-32,"Enemies",oEnemy);
			}
			break;
		case waveTypes.WALL: //spawn 1 wall of 6 enemies
			offset = irandom(7);
			for(var i = offset;i <= offset+5;i++){
				instance_create_layer(spawnArray[i],-32,"Enemies",oEnemy);
			}
			break;
	}
	timeBetweenWaves = 80; //reset timer
}