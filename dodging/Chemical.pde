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
    collide(player);
    wallCollide();
    cx+= xSpeed;
    cy+= ySpeed;
  }// setPosition

  // displays the circle
  void display() {
    fill(255);
    circle(cx, cy, cSize);
  }// display

  void collide(Player p) {
    float px = p.getPlayerX();
    float py = p.getPlayerY();
    int pl = p.getPlayerLength();
    float x1 = px - pl / 2 - radius;
    float y1 = py - radius;
    float x2 = px + pl / 2 + radius;
    if (cx >= x1 && cx <= x2 && cy >= y1 && cy <= py) {
      float angle = 1 / cos(radians(maxPlayerDegree)) / (p.playerLength / 2);
      float speed = angle * (cx - p.playerX);
      xSpeed = speed;
      ySpeed = abs(ySpeed) * -1;
    }
  }// player collide

  void wallCollide() {
    if (cx <= radius || cx >= width - radius) {
      xSpeed*= -1;
    }
    if (cy <= radius) {
      ySpeed*= -1;
    }
  }// wall collide

  boolean loseLife() {
    if (cy > height - radius) {
      return true;
    }
    return false;
  }
}
