int numChem, currChem, chemSize, rate;
boolean playing;

Chemical[] chemicals;
Player player;

void setup() {
  size(600, 600);
  numChem = 20;
  rate = 200;
  chemSize = 20;
  player = new Player(50, 50, mouseX, height - 60);
  chemicals = new Chemical[numChem];
  playing = true;
  for(int i = 0; i < numChem; i++) {
    chemicals[i] = new Chemical(chemSize, random(width - chemSize), 0, random(-3, 3), 3);
  }
}//setup

void draw() {
  background(0);
  if (playing) {
    println("p");
    player.move();
    for (int i = 0; i < currChem; i++) {
      if(chemicals[i] != null && !chemicals[i].nullified()) {
        chemicals[i].setPosition();
        chemicals[i].display();
      } else {
        chemicals[i] = null;
      }
    }
    createChem();
    moreChemicals();
  }
}

void createChem() {
  rate++;
  if (currChem >= numChem) {
    playing = false;
  } else if (rate > (20 - currChem) * 8) {
    println(currChem);
    chemicals[currChem].startMoving();
    currChem++;
    rate = 0;
  }
}

boolean moreChemicals() {
  for(int i = 0; i < numChem; i++) {
    if(chemicals[i] != null) {
      playing = true;
      return true;
    }
  }
  playing = false;
  return false;
}
