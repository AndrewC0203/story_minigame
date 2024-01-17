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
  setting = new Setting(scene);
  buttons = new Options(num);
}

void draw() {
  println(points);
  setting.display();
  buttons.display();
}

void mousePressed() {
  buttons.updateScore();
  num ++;
  scene ++;
}
