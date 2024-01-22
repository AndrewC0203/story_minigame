Setting setting;
Options buttons;

PFont font;

int scene;
int num;
int points;

/*-------maze game-------*/

int PATH = 0;
int WALL = 1;
int FINISH = 2;

boolean up, down, left, right;

Maze maze;
MazePlayer mplayer;

/*-------matching game-------*/

Tile[] pieces;
PImage p0, p1, p2, p3;

int selectedSquare = -1;
int photoSize;

boolean wrong;

void setup() {
  String[] a = PFont.list();
  for(int i = 0; i < a.length; i++) {
    println(a[i]);
  }
  size(600, 400);
  points = 50;
  scene = 1;
  num = 1;
  font = createFont("Yrsa Regular", 32);
  textFont(font);
  setting = new Setting(scene);
  buttons = new Options(num);
  p0 = loadImage("m1.jpeg");
  p1 = loadImage("m7.jpeg");
  p2 = loadImage("m3.png");
  p3 = loadImage("m4.jpeg");
  pieces = new Tile[4];
  for (int i=0; i<pieces.length; i++) {
    pieces[i] = new Tile(10, i*100+10, 80, i);
  }
  maze = new Maze();
  mplayer = new MazePlayer();
}

void draw() {
  setting.display();
  buttons.display();
  if(scene == 4) {
    if(mazeComplete()) {
      scene++;
    }
    background(0);
    movePlayer();
    mplayer.display();
    maze.setupMaze();
  }
  if (scene == 10) {
    background(0);
    displayPhotos();
    for (int i=0; i<pieces.length; i++) {
      Tile piece = pieces[i];
      if (pieces[i] != null) {
        piece.display();
      }
    }
  }
  if (ifEmpty()) {
    background(255);
    textAlign(CENTER, CENTER);
    fill(0);
    if(points > 46) {
      text("Andrew and Michelle start dating!", width/2, height/2);
    }
    else if(points > 39) {
      text("Michelle & Emily start dating and Andrew & Liam start dating", width/2, height/2);
    }
    else {
      text("Andrew and Michelle's friendship broke", width/2, height/2);
    }
  }
}

void mousePressed() {
  buttons.updateScore();
  println(points);
  if (scene != 12 && buttons.checkScene()) {
    num ++;
    scene ++;
  }
  if (scene == 9) {
    background(255);
  }
  if (scene == 10) {
    for (int i = 0; i < pieces.length; i++) {
      Tile piece = pieces[i];
      if (pieces[i] != null) {
        piece.select(mouseX, mouseY, i); // Pass the index to the select method
      }
    }
  }
}

/*-------matching game-------*/

void mouseDragged() {
  if (selectedSquare != -1) {
    Tile piece = pieces[selectedSquare];
    piece.setXY(mouseX, mouseY);
  }
}

void mouseReleased() {
  if (scene == 10) {
    selectedSquare = -1; // Reset the selected square index when the mouse is released
    for (int i=0; i<pieces.length; i++) {
      if (pieces[i] != null && pieces[i].select) {
        if (pieces[i].checkZone(mouseX, mouseY)) {
          deletePhotos(i);
          pieces[i] = null;
        } else {
          wrong = true;
          reset();
        }
      }
    }
  }
}

void keyPressed() {
  if(scene == 4) {
    if (keyPressed) {
      if (key == 'w' || keyCode == UP) {
        up = true;
      }
      if (key == 'a' || keyCode == LEFT) {
        left = true;
      }
      if (key == 's' || keyCode == DOWN) {
        down = true;
      }
      if (key == 'd' || keyCode == RIGHT) {
        right = true;
      }
    }
  }
}

void keyReleased() {
  if(scene == 4) {
    if (key == 'w' || keyCode == UP) {
      up = false;
    }
    if (key == 'a' || keyCode == LEFT) {
      left = false;
    }
    if (key == 's' || keyCode == DOWN) {
      down = false;
    }
    if (key == 'd' || keyCode == RIGHT) {
      right = false;
    }
  }
}

void deletePhotos(int i) {
  if (i == 0) {
    p0 = null;
  } else if (i == 1) {
    p1 = null;
  } else if (i == 2) {
    p2 = null;
  } else if (i == 3) {
    p3 = null;
  }
}

void displayPhotos() {
  if (p1 != null) {
    image(p1, width-100, 0, 100, 100);
  }
  if (p0 != null) {
    image(p0, width-100, 100, 100, 100);
  }
  if (p3 != null) {
    image(p3, width-100, 200, 100, 100);
  }
  if (p2 != null) {
    image(p2, width-100, 300, 100, 100);
  }
}

void displayPieces() {
  for (int i=0; i<pieces.length; i++) {
    if (pieces[i] != null) {
      pieces[i] = new Tile(10, i*100+10, 80, i);
    }
  }
}

void reset() {
  if (wrong) {
    displayPhotos();
    displayPieces();
  }
}

boolean ifEmpty() {
  if (p0 == null && p1 == null && p2 == null && p3 == null) {
    return true;
  }
  return false;
}

void movePlayer() {
  if (up) {
    mplayer.move(0, -3);
  }
  if (left) {
    mplayer.move(-3, 0);
  }
  if (down) {
    mplayer.move(0, 3);
  }
  if (right) {
    mplayer.move(3, 0);
  }
}

boolean mazeComplete() {
  if(mplayer.getX() > 545) {
    println("EEEE");
    return true;
  }
  return false;
}
