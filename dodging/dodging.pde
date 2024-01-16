

Player player;

void setup() {
  size(600,600);
  player = new Player(50, 50, mouseX, height - 60);
}//setup

void draw() {
  background(0);
  player.move();
}
