Tile[] pieces;
PImage p1, p2, p3, p4;

int selectedSquare = -1;
int photoSize;

void setup() {
  size(600, 400);
  p1 = loadImage("m7.jpeg");
  p2 = loadImage("m1.jpeg");
  p3 = loadImage("m4.jpeg");
  p4 = loadImage("m3.png");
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
    piece.display();
  }
}

void mousePressed() {
  for (int i = 0; i < pieces.length; i++) {
    Tile piece = pieces[i];
    piece.select(mouseX, mouseY, i); // Pass the index to the select method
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
  if (pieces[0].select) {
    if (pieces[0].checkZone(mouseX, mouseY)) {
      p2 = null;
    }
  }
  if (pieces[1].select) {
    if (pieces[1].checkZone(mouseX, mouseY)) {
      p1 = null;
    }
  }
  if (pieces[2].select) {
    if (pieces[2].checkZone(mouseX, mouseY)) {
      p4 = null;
    }
  }
  if (pieces[3].select) {
    if (pieces[3].checkZone(mouseX, mouseY)) {
      p3 = null;
    }
  }
}

void displayPhotos() {
  if (p1 != null) {
    image(p1, width-100, 0, 100, 100);
  }
  if (p2 != null) {
    image(p2, width-100, 100, 100, 100);
  }
  if (p3 != null) {
    image(p3, width-100, 200, 100, 100);
  }
  if (p4 != null) {
    image(p4, width-100, 300, 100, 100);
  }
}
