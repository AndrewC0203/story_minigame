

Chemical[] chemicals;
Player player;

void setup() {
  size(600,600);
  player = new Player(50, 50, mouseX, height - 60);
  chemicals = new Chemical[20];
  for(int i = 0; i < chemicals.length; i++) {
    chemicals[i] = new Chemical(20, random(width - 10) + 10, 0, random(-3,3), 3);
  }
}//setup

void draw() {
  background(0);
  player.move();
  for(int i = 0; i < chemicals.length; i++) {
    chemicals[i].setPosition();
    chemicals[i].display();
  }
}
