Tile[] pieces;
PImage p1, p2, p3, p4;

int selectedSquare = -1;
int photoSize;
int p1y;
int p2y;
int p3y;
int p4y;

void setup() {
  size(600, 400);
  p1 = loadImage("m7.jpeg");
  p2 = loadImage("m1.jpeg");
  p3 = loadImage("m4.jpeg");
  p4 = loadImage("m3.jpeg");
  pieces = new Tile[4];
  for(int i=0; i<pieces.length; i++) {
    pieces[i] = new Tile(10, i*100+10, 80, i);
  }
}

void draw() {
  background(0);
  for(int i=0; i<pieces.length; i++) {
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
    println(selectedSquare);
    piece.setXY(mouseX, mouseY);
  }
}

void mouseReleased() {
  selectedSquare = -1; // Reset the selected square index when the mouse is released
}
