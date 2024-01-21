Setting setting;
Options buttons;

PFont font;

int scene;
int num;
int points;

void setup() {
  size(600, 400);
  points = 50;
  scene = 1;
  num = 1;
  font = createFont("Georgia", 32);
  textFont(font);
  setting = new Setting(9);
  buttons = new Options(9);
}

void draw() {

  setting.display();
  buttons.display();
}

void mousePressed() {

  buttons.updateScore();
  println(points);
  //num ++;
  //scene ++;
}
