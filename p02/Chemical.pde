class Chemical {
  // instance variables
  int cSize;
  float cx, cy, xSpeed, ySpeed, radius;
  boolean canMove;
  PImage chem;

  // constructor
  Chemical(int s, float x, float y, float xs, float ys) {
    cSize = s;
    radius = cSize / 2;
    cx = x;
    cy = y;
    xSpeed = xs;
    ySpeed = ys;    
    chem = loadImage("chem.jpeg");
  }// Chemical

  // methods
  // calls all of the methods to check for collisions with either walls or player
  void setPosition() {
    cx+= xSpeed;
    cy+= ySpeed;
    if(collide(cplayer)) {
      points-= 2;
      scene = 9;
      num++;
      changeScene = true;
    }
    wallCollide();
  }// setPosition

  // displays the circle
  void display() {
    fill(255);
    image(chem, cx, cy, cSize, cSize);
  }// display

  boolean collide(ChemicalPlayer p) {
    // px and py will be the top left corner of the player
    int pl = p.getPlayerLength();
    int ph = p.getPlayerHeight();
    float px = p.getPlayerX() - pl / 2;
    float py = p.getPlayerY() - ph / 2;
    if (px > cx + cSize || px + pl < cx || py > cy + cSize || py + ph < cy) {
      return false;
    }
    return true;
  }// player collide

  void wallCollide() {
    if (cx <= 0 || cx >= width - 20) {
      xSpeed*= -1;
    }
  }// wall collide
  
  boolean nullified() {
    if(cy > height) {
      return true;
    }
    return false;
  }
  
  void startMoving() {
    canMove = true;
  }
}
