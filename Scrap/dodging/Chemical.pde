class Chemical {
  // instance variables
  int cSize;
  float cx, cy, xSpeed, ySpeed, radius;

  // constructor
  Chemical(int s, float x, float y, float xs, float ys) {
    cSize = s;
    radius = cSize / 2;
    cx = x;
    cy = y;
    xSpeed = xs;
    ySpeed = ys;
  }// Chemical

  // methods
  // calls all of the methods to check for collisions with either walls or player
  void setPosition() {
    cx+= xSpeed;
    cy+= ySpeed;
    if(collide(player)) {
      playing = false;
    }
    wallCollide();
  }// setPosition

  // displays the circle
  void display() {
    fill(255);
    square(cx, cy, cSize);
  }// display

  boolean collide(Player p) {
    // px and py will be the top left corner of the player
    int pl = p.getPlayerLength();
    int ph = p.getPlayerHeight();
    float px = p.getPlayerX() - pl / 2;
    float py = p.getPlayerY() - ph / 2;
    //FIX
    println(px, py, cx, cy);
    if (px < cx + cSize && px + pl < cx && py > cy + cSize && py + ph < cy) {
      return false;
    }
    return true;
  }// player collide

  void wallCollide() {
    if (cx <= 0 || cx >= width - 20) {
      xSpeed*= -1;
    }
  }// wall collide
}
