// constants
int PATH = 0;
int WALL = 1;
int FINISH = 2;

color PATH_COLOR = 0;
color WALL_COLOR = 255;
color FINISH_COLOR = color(0, 255, 0);
// variables
Maze maze;
Player player;

void setup() {
  size(810,810);
  background(255);
  maze = new Maze();
  player = new Player();
  println(maze.maze[32][0]);
} // setup

void draw() {
  background(255);
  maze.setupMaze();
  player.display();
} // draw

void keyPressed() {
  if(keyPressed) {
    if(key == 'w' || keyCode == UP) {
      player.move(0, -2);
    }
    if(key == 'a' || keyCode == LEFT) {
      player.move(-2, 0);
    }
    if(key == 's' || keyCode == DOWN) {
      player.move(0, 2);
    }
    if(key == 'd' || keyCode == RIGHT) {
      player.move(2, 0);
    }
  }
}
