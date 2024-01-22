Tile[] pieces;
PImage p0, p1, p2, p3;

int selectedSquare = -1;
int photoSize;

boolean wrong;

void setup() {
  size(600, 400);
  p0 = loadImage("m1.jpeg");
  p1 = loadImage("m7.jpeg");
  p2 = loadImage("m3.png");
  p3 = loadImage("m4.jpeg");
  pieces = new Tile[4];
  for (int i=0; i<pieces.length; i++) {
    pieces[i] = new Tile(10, i*100+10, 80, i);
  }
}

void draw() {
  background(0);
  displayPhotos();
  for (int i=0; i<pieces.length; i++) {
    Tile piece = pieces[i];
    if (pieces[i] != null) {
      piece.display();
    }
  }
}

void mousePressed() {
  for (int i = 0; i < pieces.length; i++) {
    Tile piece = pieces[i];
    if (pieces[i] != null) {
      piece.select(mouseX, mouseY, i); // Pass the index to the select method
    }
  }
}

void mouseDragged() {
  if (selectedSquare != -1) {
    Tile piece = pieces[selectedSquare];
    piece.setXY(mouseX, mouseY);
  }
}

void mouseReleased() {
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
    fill(255);
    text("wrong", 0, 0);
  }
}
