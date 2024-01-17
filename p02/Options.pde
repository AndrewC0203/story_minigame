class Options {
  int middle = width/2;
  int x, y, h, w;

  Options(int n) {
    num = n;
  }

  void display() {
    textSize(15);
    fill(255);
    if (num == 1) {
      x = middle - 200;
      y = 30;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("ignore and throw it into the trash", middle, 40);
      text("ask Andrew if he saw the person", middle, 75);
      text("ignore", middle, 110);
      text("Michelle gets a secret love note when she gets back from the bathroom. She should", width/2, 10);
    }
    if (num == 2) {
      textSize(15);
      x = middle - 200;
      y = 35;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("agree", middle, y+10);
      text("hesitate to agree", middle, y+45);
      text("reject", middle, y+80);
      textSize(13);
      text("Andrew tells Michelle he did not see who put the note and goes on to invite her to junior prom." + "\n" + "She should", width/2, 15);
    }
    if (num == 3) {
      x = 0;
      y = height/2;
      w = 350;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(LEFT, TOP);
      text("go up to Michelle and ask her to dance", x+40, y+5);
      text("go up to Michelle and ask how she is doing", x+40, y+40);
      text("stay where he is", x+40, y+75);
      fill(255); //fix later
      text("At prom, Andrew sees Michelle with Emily. He should", x+20, y-30);
    }
    if (num == 4) {
      x = 0;
      y = height/2-150;
      w = 200;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(LEFT, TOP);
      text("walk her home", x+20, y+5);
      text("ger her an uber", x+20, y+40);
      text("tell her to get home safe", x+20, y+75);
      fill(255);
      text("After prom, Andrew walks out with Michelle, and it is raining outside. He should", x+5, 15);
    }
  }

  boolean check(int x, int y, int w, int h) {
    if ((x < mouseX && mouseX < x+w) && (y < mouseY && mouseY < y+h)) {
      return true;
    }
    return false;
  }

  void updateScore() {
    if (check(x, y, w, h)) {
      points += 0;
    } else if (check(x, y+35, w, h)) {
      points -= 1;
    } else if (check(x, y+70, w, h)) {
      points -= 2;
    }
  }
}
