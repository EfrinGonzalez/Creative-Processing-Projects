//The MIT License (MIT) - See Licence.txt for details

//Copyright (c) 2013 Mick Grierson, Matthew Yee-King, Marco Gillies



// Create a variable to hold our image
PImage img;

void setup()
{
  size(420, 280);
  // load the image  from file
  img = loadImage("movie44.jpg");
}

void draw()
{
  // display the image
  image(img, 0, 0);
}
