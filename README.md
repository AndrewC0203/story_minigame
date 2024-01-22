[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-24ddc0f5d75046c5622901739e7c5dd533143b0c8e959d652212380cedb1ea36.svg)](https://classroom.github.com/a/tYRS48oU)
# NeXTCS Final Project
### Name 0: Michelle Zhu
### Name 1: Andrew Choi
### Class period: 4

---

### Project Description
Provide a high-level description of your project. Include explanatory links if you think they will be helpful.
It's a relationship/dating story game where the player has to answer prompts and gain points to pass or lose points to fail. In the stories, there will be interactive games such as escaping the maze, dodging attacks, and remembering character details.

### Class Topic Usage
Explain what topics from this year you will be using in this project, and how they will be used.
2D array for: responses to prompts, 
Graphical program for: main story & interactive games
Keyboard: interactive games
Mouse: main story (selecting options)
Classes: main characters & games

### Controls
How will your program be controlled? List all keyboard commands and mouse interactions.

Keyboard Commands:
- a & LEFT: move to the left
- w & UP: move upwards
- d & RIGHT: move to the right
- s & DOWN: move downwards
- r: reset the game
- b: go back to the last scene

Mouse Control:
- Mouse movement: N/A
- Mouse pressed: selecting responses/options

### Classes
What classes will you be creating for this project? Include the instance variables and methods that you believe you will need. You will be required to create at least 2 different classes. If you are going to use classes similar to those we've made for previous assignments, you will have to add new features to them.

Main characters class in story
- instance variables: dialogues
- methods: move, display, dialogues, 

Story class
- instance variables: scenes
- methods: scenes, display

Maze
- instance variables: movement (x,y), color, move
- methods: move, display, successCheck

Attacks
- instance variables: movement (x,y), points
- methods: attackCheck, display, throwObjects

Match
- instance variables: questions, 
- methods: questions, answerCheck, display

## Final version.

### Project Description
Our project features an interactive, game embedded relationship story. The story contains 9 scenes and 3 mini games (escape the maze, dodge, match) in between scenes. The player has a starting score of 50 points. Each of the scenes contains one multiple choice question with 3 different responses; each of the responses corresponds to a different point deduction. At the end of all 9 scenes, the player’s total score will be calculated, and depending on the score range, the player will trigger one of the 3 potential endings.

### How-To
Keys:

	•	a & LEFT: move to the left
 
	•	w & UP: move upwards
 
	•	d & RIGHT: move to the right
 
	•	s & DOWN: move downwards

keyPressed:

	•	used to control movements in maze game

keyReleased:

	•	used to control movements in maze game

mousePressed:
	•	updates score
 
	•	check scenes
 
 	•	used to select options
  
	•	used to select text boxes in matching game

mouseDragged:

	•	used to drag text boxes in matching game

mouseReleased:

	•	used to check matching text boxes and photos in matching game


### Changes
	We got rid of the resetting and going back to the previous scene features because we thought it would be more interesting that way because the player wouldn’t be able to jump back and forth to try different answer choices. Instead of picking different answer choices to test things out every scene, the player would need to stick to their answers.
