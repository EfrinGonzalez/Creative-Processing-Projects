//The MIT License (MIT) - See Licence.txt for details

//Copyright (c) 2013 Mick Grierson, Matthew Yee-King, Marco Gillies


Maxim maxim;
AudioPlayer player;
float time = 0;
void setup()
{
  
  size(640, 640);
  
  background(100,10,100);

  rectMode(CENTER);
  rotate(radians(90));
  translate(width/2, 0);
  fill(255, 0, 0);
  rect(0, 0, 250, 250);


 maxim = new Maxim(this);
  player = maxim.loadFile("mykbeat.wav");
  player.setLooping(false);//Play just once

frameRate(25);
}

void draw()
{
// code that happens every frame
 translate(width*0.5,height*0.5);
  fill(200, 200, 255);//red, green, blue in the middle of any shape
  translate(width*0.5,height*0.5); /* translate all the drawing to the middle of the screen */
  noFill(); /*stop the computer filling in shapes*/
  time=time+0.01; /* update the value in the variable 'time'. This means that we add 1 to 'time' every frame */
  for (int i = 1;i < 20; i++) { /* this for loop organises the drawing. It will do the drawing 20 times (between 0 and 19)  */
  rotate(time);
  rect(200, 200,
     i*10, i*10);}


 for (int i = 1;i < 20; i++) { /* this for loop organises the drawing. It will do the drawing 20 times (between 0 and 19)  */
  rotate(time);
  fill(20,20,20);
  rect(i,i,i*5,i*5);}

for (int i = 1;i < 20; i++) { /* this for loop organises the drawing. It will do the drawing 20 times (between 0 and 19)  */
  rotate(time);
  fill(40,40,40);
  rect(i+5,i+5,i*15,i*15);}

}

void mouseDragged()
{
// code that happens when the mouse moves
// with the button down
}

void mousePressed()
{
  // player.cue(0);//Rewind the record to the beginning 
  //player.play();//and then plays it
  
  /*translate(width*0.5,height*0.5);
  fill(200, 200, 255);//red, green, blue in the middle of any shape
  translate(width*0.5,height*0.5); /* translate all the drawing to the middle of the screen */
  /*noFill(); /*stop the computer filling in shapes*/
/*  time=time+0.01; /* update the value in the variable 'time'. This means that we add 1 to 'time' every frame */
  //for (int i = 0;i < 20; i++) { /* this for loop organises the drawing. It will do the drawing 20 times (between 0 and 19)  */
  //rotate(time);
  //rect(0, 0,
  //   i*20, i*20);
  //}
}

void mouseReleased()
{
  //player.stop();
// code that happens when the mouse button
// is released
}

