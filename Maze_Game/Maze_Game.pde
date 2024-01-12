// constants
int WALL = 0;
int PATH = 1;
int FINISH = 2;

color PATH_COLOR = 0;
color WALL_COLOR = 255;
color FINISH_COLOR = color(0, 255, 0);
// variables
Maze maze;

void setup() {
  size(810,810);
  background(255);
  maze = new Maze();
} // setup

void draw() {
  
} // draw
