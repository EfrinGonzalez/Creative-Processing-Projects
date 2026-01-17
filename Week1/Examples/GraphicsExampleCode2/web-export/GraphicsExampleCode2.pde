
void setup()
{
  size(640, 480);
  background(255);  
}

void mouseDragged()
{
     //(previous mouse position,
     //mouse position)in a continuous line c
  line(pmouseX, pmouseY, 
       mouseX, mouseY);
}
void draw()
{
}

