class ChemicalPlayer {
  // instance variables
  int playerLength, playerHeight;
  float playerX, playerY;

  // constructor
  ChemicalPlayer(int h, int l, int x, int y) {
    playerLength = l;
    playerHeight = h;
    playerX = x;
    playerY = y;
  }// Player

  // methods
  // moves the player to the mouse x position
  void move() {
    fill(255);
    rect(playerX - playerLength / 2, playerY - playerHeight / 2, playerLength, playerHeight);
    playerX = mouseX;
  }// move
  float getPlayerX() {
    return playerX;
  }
  float getPlayerY() {
    return playerY;
  }
  int getPlayerLength() {
    return playerLength;
  }
  int getPlayerHeight() {
    return playerHeight;
  }
}
