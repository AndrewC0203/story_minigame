Setting setting;
Options buttons;

PFont font;

int scene;
int num;
int points;

boolean changeScene;

/*-------maze game-------*/

int PATH = 0;
int WALL = 1;
int FINISH = 2;

boolean up, down, left, right;

Maze maze;
MazePlayer mplayer;

/*-------chemical game-------*/

int numChem, currChem, chemSize, rate;

Chemical[] chemicals;
ChemicalPlayer cplayer;

/*-------matching game-------*/

Tile[] pieces;
PImage p0, p1, p2, p3;

int selectedSquare = -1;
int photoSize;

boolean wrong;

void setup() {
  size(600, 400);
  points = 50;
  scene = 1;
  num = 1;
  //font = createFont("Georgia", 32);
  //textFont(font);
  setting = new Setting(scene);
  buttons = new Options(num);
  p0 = loadImage("m1.jpeg");
  p1 = loadImage("m7.jpeg");
  p2 = loadImage("m3.png");
  p3 = loadImage("m4.jpeg");
  pieces = new Tile[4];
  changeScene = true;
  for (int i=0; i<pieces.length; i++) {
    pieces[i] = new Tile(10, i*100+10, 80, i);
  }
  maze = new Maze();
  mplayer = new MazePlayer();
  numChem = 30;
  rate = 200;
  chemSize = 20;
  cplayer = new ChemicalPlayer(50, 50, mouseX, height - 60);
  chemicals = new Chemical[numChem];
  for(int i = 0; i < numChem; i++) {
    chemicals[i] = new Chemical(chemSize, random(width - chemSize), 0, random(-3, 3), 3);
  }
}

void draw() {
  if(changeScene) {
    setting.display();
    changeScene = false;
  }
  buttons.display();
  if(scene == 4) {
    textAlign(LEFT, TOP);
    fill(255,0,0);
    text("Find your way through the party!", 0, 0);
    if(mazeComplete()) {
      scene++;
      num++;
      changeScene = true;
    }
    background(0);
    movePlayer();
    mplayer.display();
    maze.setupMaze();
  }
  if(scene == 8) {
    background(0);
    textAlign(LEFT, TOP);
    fill(255, 0, 0);
    text("Use your mouse to dodge the chemicals!", 0, 0);
    cplayer.move();
    for (int i = 0; i < currChem; i++) {
      if(chemicals[i] != null && !chemicals[i].nullified()) {
        chemicals[i].setPosition();
        chemicals[i].display();
      } else {
        chemicals[i] = null;
      }
    }
    createChem();
    if(!moreChemicals()) {
      scene++;
      num++;
      changeScene = true;
    }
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
  if (scene != 12 && buttons.checkScene()) {
    num ++;
    scene ++;
    changeScene = true;
  }
  /*if (scene == 9) {
    background(255);
  }*/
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
    return true;
  }
  return false;
}

void createChem() {
  rate++;
  if (currChem < numChem && rate > (numChem - currChem) * 6) {
    chemicals[currChem].startMoving();
    currChem++;
    rate = 0;
  }
}

boolean moreChemicals() {
  for(int i = 0; i < numChem; i++) {
    if(chemicals[i] != null) {
      return true;
    }
  }
  return false;
}
