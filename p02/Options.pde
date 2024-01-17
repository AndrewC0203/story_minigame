class Options {
  int num;
  int middle = width/2;

  Options(int n) {
    num = n;
  }

  void display() {
    textAlign(CENTER, CENTER);
    textSize(15);
    if (num == 1) {
      fill(255);
      rect(middle-200, 30, 400, 30, 20);
      rect(middle-200, 65, 400, 30, 20);
      rect(middle-200, 100, 400, 30, 20);
      fill(0);
      text("ignore and throw it into the trash", middle, 40);
      text("ask Andrew if he saw the person", middle, 75);
      text("ignore", middle, 110);
      text("Michelle gets a secret love note when she gets back from the bathroom. She should:", width/2, 10);
    }
    if (num == 2) {
      fill(255);
      rect(middle-200, 30, 400, 30, 20);
      rect(middle-200, 65, 400, 30, 20);
      rect(middle-200, 100, 400, 30, 20);
      fill(0);
      text("ignore and throw it into the trash", middle, 40);
      text("ask Andrew if he saw the person", middle, 75);
      text("ignore", middle, 110);
      text("Andrew tells Michelle he did not see and goes on to invite her to junior prom. She should", width/2, 10);
    }
  }

  boolean check(int x, int y, int w, int h) {
    if ((x < mouseX && mouseX < x+w) && (y < mouseY && mouseY < y+h)) {
      return true;
    }
    return false;
  }

  void mousePressed() {
    num ++;
    if(num == 1) {
      if(check(middle-200, 30, 400, 30)) {
        points += 0;
      }
      if(check(middle-200, 65, 400, 30)) {
        points -= 1;
      }
      if(check(middle-200, 100, 400, 30)) {
        points -= 2;
      }
    }
  }

  void updateScore() {
    
  }
}
