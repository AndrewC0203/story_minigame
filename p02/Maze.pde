class Maze {
  // instance variables
  // each "wall" to "path" ratio will be 1:9, and the maze is a square
  int[][] maze;

  // constructor
  Maze() {
    setupMaze();
  }// constructor

  // methods
  void setupMaze() {
    maze = new int[71][71];
    // for drawing the squares
    noStroke();
    for (int r = 0; r < 71; r++) {
      for (int c = 0; c < 71; c++) {
        // only possibilities of having a wall
        if (r % 10 == 0 || c % 10 == 0) {
          assignTile(r, c);
        } else {
          drawTile(r, c, PATH);
        }
      }
    }
  }// setupMaze

  void assignTile(int r, int c) {
    // draws top and bottom horizontal lines

    if (r == 0 || r == 70) {
      drawTile(r, c, WALL);
    }
    // draws 2 columns on the left and right, with an opening in the middle for start/end

    if (c == 0 || c == 70) {
      // draws the finish section
      // finish is the same length as the path which is 9
      if (r > 30 && r < 40) {
        if (c == 70) {
          drawTile(r, c, FINISH);
        }
        if (c == 0) {
          drawTile(r, c, PATH);
        }
        // draws the walls around the start and finish
      } else {
        drawTile(r, c, WALL);
      }
    }
    // draws all of the rows in the maze

    if (r == 10) {
      // walls span 11 to cover the path of length 9 plus 1 for each of the borders
      if ((c >= 30 && c <= 40) || (c >= 50 && c <= 60)) {
        drawTile(r, c, WALL);
      }
    }

    if (r == 20) {
      if (c >= 20 && c <= 40) {
        drawTile(r, c, WALL);
      }
    }

    if (r == 30) {
      if ((c >= 0 && c <= 10) || (c >= 40 && c <= 50) || (c >= 60 & c <= 70)) {
        drawTile(r, c, WALL);
      }
    }

    if (r == 40) {
      if ((c >= 0 && c <= 10) || (c >= 20 && c <= 30) || (c >= 60 && c <= 70)) {
        drawTile(r, c, WALL);
      }
    }

    if (r == 50) {
      if ((c >= 10 && c <= 20) || (c >= 30 && c <= 50)) {
        drawTile(r, c, WALL);
      }
    }

    if (r == 60) {
      if ((c >= 0 && c <= 10) || (c >= 40 && c <= 60)) {
        drawTile(r, c, WALL);
      }
    }
    // draws all of the columns in the maze

    if (c == 10) {
      if (r >= 10 && r <= 30) {
        drawTile(r, c, WALL);
      }
    }

    if (c == 20) {
      if (r >= 10) {
        drawTile(r, c, WALL);
      }
    }

    if (c == 30) {
      if ((r >= 0 && r <= 10) || (r >= 30 && r <= 40) || (r >= 50 && r <= 60)) {
        drawTile(r, c, WALL);
      }
    }

    if (c == 40) {
      if ((r >= 30 && r <= 50) || (r >= 60 && r <= 70)) {
        drawTile(r, c, WALL);
      }
    }

    if (c == 50) {
      if ((r >= 0 && r <= 30) || (r >= 40 && r <= 50)) {
        drawTile(r, c, WALL);
      }
    }

    if (c == 60) {
      if ((r >= 20 && r <= 30) || (r >= 40 && r <= 50)) {
        drawTile(r, c, WALL);
      }
    }
  }// assignTile

  void drawTile(int r, int c, int material) {
    // assume size is 810 by 810 and maze size is 700 by 700
    int x = c * 10 + 50;
    int y = r * 10 + 50;
    int size = 10;
    if(material == FINISH) {
      fill(0, 255, 0);
      square(x, y, size);
    }
    if(material == WALL) {
      fill(0);
      square(x, y, size);
    }
    maze[r][c] = material;
  }// drawSquare

  boolean canMove(int newX, int newY, int apothem) {
    // max distance the centers can be either in the x or y plane. 5 is the apothem of the wall squares.
    int maxCenterDist = abs(apothem + 5);
    for(int r = 0; r < 71; r++) {
      for(int c = 0; c < 71; c++) {
        if(maze[r][c] == WALL) {
          // center of each "tile"
          int tileCX = c * 10 + 55;
          int tileCY = r * 10 + 55;
            // since canMove will only take a change in either x or y (not both) this or statement works.
            if(abs(newX - tileCX) < maxCenterDist - 1 && abs(newY - tileCY) < maxCenterDist - 1) {
              println("false, x", abs(newX - tileCX), newX, tileCX, abs(newY - tileCY), newY, tileCY, maxCenterDist, r, c);
              return false;
            }
          }
        }
    }
    println("true");
    return true;
  }// canMove
}// Maze
