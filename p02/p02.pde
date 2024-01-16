Setting setting;
Options buttons;

int scene;
PFont font;
int points;

void setup() {
  size(600, 400);
  setting = new Setting(2);
  buttons = new Options(2);
  String[] fontList = PFont.list();
}

void draw() {
  font = createFont("Georgia", 32);
  textFont(font);
  setting.display();
  buttons.display();
}
