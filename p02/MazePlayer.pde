class MazePlayer { 
  // instance variables
  // x and y represent the center of the square
  int x, y;
  int size;
  int apothem;
  
  PImage m1;
  
  // constructor
  MazePlayer() {
    x = 50;
    y = height / 2;
    size = 25;
    apothem = size / 2;
    m1 = loadImage("m1.jpeg");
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
    circle(x, y, 100);
    fill(0, 0, 255);
    image(m1, x-apothem, y-apothem, size, size);
  }// display
  
  int getX() {
    return x + apothem;
  }
} // Player
