Setting setting;
int scene;

void setup() {
  size(600,400);
}

void draw() {
  setting = new Setting(scene);
  setting.display();
  scene ++;
}
