Setting setting;
int scene;

void setup() {
  size(600,400);
  setting = new Setting(1);
}

void draw() {
  setting.display();
}
