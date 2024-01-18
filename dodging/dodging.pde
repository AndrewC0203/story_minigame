int numChem, currChem, rate;

Chemical[] chemicals;
Player player;

void setup() {
  size(600,600);
  numChem = 20;
  rate = 120;
  player = new Player(50, 50, mouseX, height - 60);
  chemicals = new Chemical[numChem];
}//setup

void draw() {
  background(0);
  player.move();
  for(int i = 0; i < currChem; i++) {
    chemicals[i].setPosition();
    chemicals[i].display();
  }
}
