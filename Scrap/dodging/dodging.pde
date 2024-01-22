int numChem, currChem, rate;
boolean playing;

Chemical[] chemicals;
Player player;

void setup() {
  size(600,600);
  numChem = 20;
  rate = 200;
  player = new Player(50, 50, mouseX, height - 60);
  chemicals = new Chemical[numChem];
  playing = true;
}//setup

void draw() {
  background(0);
  if(playing) {
    player.move();
    for(int i = 0; i < currChem; i++) {
      chemicals[i].setPosition();
      chemicals[i].display();
    }
    createChem();
  }
}

void createChem() {
   rate++;
   if(currChem >= numChem) {
     playing = false;
   } else if(rate > (20 - currChem) * 10) {
     chemicals[currChem] = new Chemical(20, random(width - 20), 0, random(-3,3), 3);
     currChem++;
     rate = 0;
   }
   println(rate);
}
