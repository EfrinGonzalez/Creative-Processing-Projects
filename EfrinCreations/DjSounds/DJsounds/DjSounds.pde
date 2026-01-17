//The MIT License (MIT) - See Licence.txt for details

//Copyright (c) 2013 Mick Grierson, Matthew Yee-King, Marco Gillies


/** Test sketch for the android API
 */
Maxim maxi;
AudioPlayer player1,player2, player3, player4;

boolean buttonOnTopLeft;
boolean buttonOnTopRight;
boolean buttonOnBottomLeft;
boolean buttonOnBottomRight;

void setup() {
  size(500, 500);
  maxi = new Maxim(this);
  
  player1 = maxi.loadFile("ping.wav");
  player2 = maxi.loadFile("punch.wav");
  player3 = maxi.loadFile("pispis.wav");
  player4 = maxi.loadFile("yeah.wav");
  
  player1.setLooping(true);
  player2.setLooping(true);
  player3.setLooping(true);
  player4.setLooping(true);
  
  
  buttonOnTopLeft = false;
  buttonOnTopRight = false;
  buttonOnBottomLeft = false;
  buttonOnBottomRight = false;
  
}

void draw() {
  float ratio =0;
  //-----------------
  // set the fill colour for the stop/ start
  // buttonOnTopLeft
  if (buttonOnTopLeft){
    fill(255, 0, 0);
  }
  else {
    fill(0, 255, 0);
  }
  rect(0, 0, width/2, height/2);
  
  //---------------------
  // set the fill colour for the stop/ start
  // buttonOnTopRight
  if (buttonOnTopRight){
    fill(255, 0, 0);
  }
  else {
    fill(0, 255,0);
  }  
  // draw the stop/ start button  
  rect(width/2, 0, width/2, height/2);
  
  //----------------------
  // set the fill colour for the stop/ start
  // buttonOnBottomLeft
  if (buttonOnBottomLeft){
    fill(255, 0, 0);
  }
  else {
    fill(0, 255,0);
  }  
  // draw the stop/ start button  
  rect(0, height/2, width/2, height/2 );
  
  // set the fill colour for the stop/ start
  // buttonOnBottomRight
  if (buttonOnBottomRight){
    fill(255, 0, 0);
  }
  else {
    fill(0, 255,0);
  }  
  // draw the stop/ start button  
  rect(width/2, height/2, width, height );
  
  // did they move the mouse around
  // in the bottom half of the screen
  // (/ move their finger around)
 /* if (mouseY > height/ 2) {
    ratio = (float) mouseX / (float) width;
    ratio *= 2;
    player1.speed(ratio);
    player2.speed(ratio);
  }
  fill(ratio * 127);
  rect(0, height/2, width, height/2);
  */
  

}

void mousePressed() {
  // check if the pressed
  // the button on the top left half part
  if ((mouseY < height/2) && (mouseX < width/2)){
  
   // toggle the boolean
    // to the opposite state
    buttonOnTopLeft = !buttonOnTopLeft;
    // now change the state
    // of the player1 based on the 
    // new state of the boolean
    if (buttonOnTopLeft){
        player1.cue(0);
        player1.play();
    }
    else {
      player1.stop();
    }
   } 
  
  //----
    // check if the pressed
  // the button on the bottom left half part
  if ((mouseY > height/2) && (mouseX < width/2)){
  
   // toggle the boolean
    // to the opposite state
    buttonOnBottomLeft = !buttonOnBottomLeft;
    // now change the state
    // of the player1 based on the 
    // new state of the boolean
    if (buttonOnBottomLeft){
        player3.cue(0);
        player3.play();
    }
    else {
      player3.stop();
    }
   } 
  //-----
  
   // check if the pressed
  // the button on the top right half part
 if ((mouseY < height/2) && (mouseX > width/2)){
    // toggle the boolean
    // to the opposite state
    buttonOnTopRight = !buttonOnTopRight;
    // now change the state
    // of the player1 based on the 
    // new state of the boolean
    if (buttonOnTopRight){
        player2.cue(0);
        player2.play();
    }
    else {
      player2.stop();
    }      
  } 
  //---
  // check if the pressed
  // the button on the bottom right half part
 if ((mouseY > height/2) && (mouseX > width/2)){
    // toggle the boolean
    // to the opposite state
    buttonOnBottomRight = !buttonOnBottomRight;
    // now change the state
    // of the player1 based on the 
    // new state of the boolean
    if (buttonOnBottomRight){
        player4.cue(0);
        player4.play();
    }
    else {
      player4.stop();
    }      
  }
} 


