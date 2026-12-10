spawnArray = []
for (var i = 0; i <= 12; i++){
	spawnArray[i] = i*64+32;	
}
timeBetweenWaves = 100;

enum waveTypes {GRATER,TWOWALL,RANDOMDIST,WALL}