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
      text("ignore and throw it into the trash", middle, y+15);
      text("ask Andrew if he saw the person", middle, y+50);
      text("ignore", middle, y+85);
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
    if(num == 5) {
      x = middle - 200;
      y = 35;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("partner with Andrew", middle, y+15);
      text("partner with Emily", middle, y+50);
      text("pretend to be sick and leave class", middle, y+85);
      text("Next morning, in the chemistry lab, Michelle needs to decide whom to partner with.", width/2, 10);
      text("Michelle should", width/2, 25);
    }
    if (num == 6) {
      x = middle - 200;
      y = 35;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("dodge", middle, y+15);
      text("stand still", middle, y+50);
      text("hide behind someone", middle, y+85);
      text("During the lab, someone accidentally spilled chemicals while walking towards Michelle.", width/2, 10);
      text("Michelle should", width/2, 25);
    }
    if(num == 7) {
      x = middle - 200;
      y = 30;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("stand Liam up to hang out with Michelle", middle, y+15);
      text("tell Michelle that he already agreed to hang out with Liam", middle, y+50);
      text("tell Michelle to hang out with Emily instead", middle, y+85);
      text("After school, Michelle asks Andrew to hang out. Andrew should", width/2, 10);
    }
    if(num == 8) {
      x = middle - 200;
      y = 35;
      w = 400;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, CENTER);
      text("ignore Liam", middle, y+15);
      text("give Liam the answer", middle, y+50);
      text("tell Liam to ask someone else", middle, y+85);
      text("On a math quiz, Liam asks Andrew to give him answers. Andrew notices Michelle around.", width/2, 10);
      text("He should", width/2, 25);
    }
    if(num == 9) {
      x = 50;
      y = height/2-50;
      w = 200;
      h = 30;
      rect(x, y, w, h, 20);
      rect(x, y+35, w, h, 20);
      rect(x, y+70, w, h, 20);
      fill(0);
      textAlign(CENTER, TOP);
      text("walk her home", 150, y+10);
      text("ger her an uber", 150, y+45);
      text("tell her to get home safe", 150, y+80);
      text("After prom, Andrew walks out with Michelle, and it is raining outside. He should", 5, y-45, middle, 100);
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
