class Setting {
  PImage img1, img3, img4, img5, img7, img8;
  PImage m1, m3, m4, m5, m7, m9;
  PImage a1, a4, a5, a7, a8;
  PImage e3, l8;
  
  Setting(int s) {
    scene = s;
  }
  
  void display() {
    if(scene == 1 || scene == 2) {
      img1 = loadImage("chemistry.jpeg");
      image(img1, 0, 0, width, height);
      m1 = loadImage("m1.jpeg");
      image(m1, 50, 150, 150, 225);
      a1 = loadImage("a1.jpeg");
      image(a1, 250, 150, 150, 225);
    }
    else if(scene == 3) {
      img3 = loadImage("dance.jpeg");
      image(img3, 0, 0, width, height);
      m3 = loadImage("m3.png");
      image(m3, width/2, 100, 300, 300);
      e3 = loadImage("e3.png");
      image(e3, width-200, 0, 175, 175);
    }
    else if(scene == 4) {
      img4 = loadImage("rain.jpeg");
      image(img4, 0, 0, width, height);
      m4 = loadImage("m4.jpeg");
      image(m4, width-150, 150, 150, 150);
      a4 = loadImage("a4.jpeg");
      image(a4, width/2, 100, 150, 150);
    }
    else if(scene == 5 || scene == 6) {
      img5 = loadImage("lab.jpeg");
      image(img5, 0, 0, width, height);
      m5 = loadImage("m1.jpeg");
      image(m5, 350, 150, 170, 230);
      a5 = loadImage("a5.jpeg");
      image(a5, 50, 150, 170, 225);
    }
    else if(scene == 7) {
      img7 = loadImage("school.jpeg");
      image(img7, 0, 0, width, height);
      m7 = loadImage("m7.jpeg");
      image(m7, 50, 160, 170, 210);
      a7 = loadImage("a7.jpeg");
      image(a7, 350, 150, 170, 225);
    }
    else if(scene == 8) {
      img8 = loadImage("test.jpeg");
      image(img8, 0, 0, width, height);
      l8 = loadImage("l8.jpeg");
      image(l8, 50, 160, 170, 210);
      a8 = loadImage("a8.jpeg");
      image(a8, 350, 150, 180, 220);
    }
    else if(scene == 9){
      m9 = loadImage("m9.jpeg");
      image(m9, width/2, 0, width/2, height);
    }
  }
}
