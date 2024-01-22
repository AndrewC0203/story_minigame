class MazePlayer { 
  // instance variables
  // x and y represent the center of the square
  int x, y;
  int size;
  int apothem;
  
  // constructor
  MazePlayer() {
    x = 50;
    y = height / 2;
    size = 50;
    apothem = size / 2;
    fill(0,0,255);
    square(x - apothem, y - apothem, size);
  }// constructor
  
  void move(int changeX, int changeY) {
    int newX = x + changeX;
    int newY = y + changeY;
    if(maze.canMove(newX, newY, apothem)) {
      x = newX;
      y = newY;
    }
  }// move
  
  void display() {
    fill(255);
    circle(x, y, 250);
    fill(0, 0, 255);
    square(x - apothem, y - apothem, size);
  }// display
  
  int getX() {
    return x + apothem;
  }
} // Player
