Setting setting;
Options buttons;

int scene;
PFont font;
int points;

void setup() {
  size(600, 400);
  scene = 1;
  setting = new Setting(scene);
  buttons = new Options(scene);
  String[] fontList = PFont.list();
}

void draw() {
  font = createFont("Georgia", 32);
  textFont(font);
  setting.display();
  buttons.display();
  println(points);
  buttons.mousePressed();
}

void mousePressed() {
  buttons = new Options(scene);
  scene ++;
}
