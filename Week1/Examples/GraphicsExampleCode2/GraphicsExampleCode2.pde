
void setup()
{
  size(640, 480);
  background(255);  
}

void mouseDragged()
{
     
    
 line(pmouseX, pmouseY, //(previous mouse position
      mouseX, mouseY);  //mouse position (in a continuous line)
}
