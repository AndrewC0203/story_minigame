Setting setting;
Options buttons;

int scene;
PFont font;
int points;

void setup() {
  size(600, 400);
  setting = new Setting(1);
  buttons = new Options(1);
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
