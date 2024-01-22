class Tile {
  int px, py, psize;
  int t;
  int differencex;
  int differencey;
  boolean select;
  String question;

  Tile(int x, int y, int s, int t) {
    px = x;
    py = y;
    psize = s;
    this.t = t;
    setQuestion();
  }

  void setQuestion() {
    if (t == 0) {
      question = "What was I wearing on the day I got a secret love note?";
    } else if (t == 1) {
      question = "What was I wearing when I asked you to hang out for the first time?";
    } else if (t == 2) {
      question = "What was I wearing at junior prom?";
    } else if (t == 3) {
      question = "What was I wearing after junior prom?";
    }
  }

  void display() {
    fill(255);
    square(px, py, psize);
    fill(0);
    textSize(12);
    textAlign(LEFT, TOP);
    text(question, px+5, py+5, psize-5, psize);
  }

  void select(int x, int y, int t) {
    differencex = x - px;
    differencey = y - py;
    if (differencex <= psize && differencey <= psize && differencex > 0 && differencey > 0) {
      select = true;
      selectedSquare = t;
    } else {
      select = false;
    }
  }

  void setXY(int x, int y) {
    if (select) {
      px = x;
      py = y;
      setQuestion();
      display();
    }
  }

  boolean checkZone(int x, int y) {
    if (t == 1) {
      if (x >= width-100 && y < 100) {
        return true;
      }
    } else if (t == 0) {
      if (x >= width-100 && y >= 100 && y < 200) {
        return true;
      }
    } else if (t == 3) {
      if (x >= width-100 && y >= 200 && y < 300) {
        return true;
      }
    } else if (t == 2) {
      if (x >= width-100 && y >= 300 && y < 400) {
        return true;
      }
    }
    return false;
  }
}
