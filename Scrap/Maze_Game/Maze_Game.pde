// constants
int PATH = 0;
int WALL = 1;
int FINISH = 2;

boolean up, down, left, right;

color PATH_COLOR = 0;
color WALL_COLOR = 255;
color FINISH_COLOR = color(0, 255, 0);
// variables
Maze maze;
Player player;

void setup() {
  size(810, 810);
  background(0);
  maze = new Maze();
  player = new Player();
  println(maze.maze[32][0]);
} // setup

void draw() {
  background(0);
  movePlayer();
  player.display();
  maze.setupMaze();
  isComplete();
} // draw

void keyPressed() {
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

void keyReleased() {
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

void movePlayer() {
  if (up) {
    player.move(0, -3);
  }
  if (left) {
    player.move(-3, 0);
  }
  if (down) {
    player.move(0, 3);
  }
  if (right) {
    player.move(3, 0);
  }
}

boolean isComplete() {
  if(player.getX() > 750) {
    println("EEEE");
    return true;
  }
  return false;
}
