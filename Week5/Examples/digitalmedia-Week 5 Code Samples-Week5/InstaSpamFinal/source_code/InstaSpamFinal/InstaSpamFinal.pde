// the image that is being edited
PImage originalImage;

// images to use for button logos
PImage cameraLogo, rotateLogo;

// the overlay images that can be applied to the image
PImage [] overlays;
// images for the tint buttons
PImage [] tintImages;

// the tint colors we can apply
color [] tints; 

// radio buttons to trigger tints and overlays
RadioButtons tintButtons;
RadioButtons overlayButtons;

// button to load a file from the camera or file
Button fileButton;
// Save a local PNG without the controls.
Button saveButton;

Button rotateButton;

// whether the user interface is showing
boolean displayGUI = false;

boolean savePending = false;
volatile File selectedImage;

// the angle of rotation of the image
float angle = 0;

// the position of the center of the image, 
// this allows you to scroll it around
int imageCenterX;

void imageSelected(File selection) {
  selectedImage = selection;
}

void setup()
{
  size(480, 640);

  imageCenterX = width/2;
  originalImage = loadImage("synthesizer.jpg");
  cameraLogo = loadImage("cameraLogo.png");
  rotateLogo = loadImage("rotateLogo.png");

  tints = new color[4]; 
  tints[0] = color(0, 255, 100);
  tints[1]= color(120, 100, 0);
  tints[2] = color(0, 100, 160);
  tints[3] = color(160, 60, 10);

  tintImages = new PImage[4];
  tintImages[0] = loadImage("tintImage0.png");
  tintImages[1] = loadImage("tintImage1.png");
  tintImages[2] = loadImage("tintImage2.png");
  tintImages[3] = loadImage("tintImage3.png");

  overlays = new PImage[2];
  overlays[0] = loadImage("overlay1.png");
  overlays[1] = loadImage("overlay2.png");

  overlayButtons = new RadioButtons(overlays.length, 10, height-50, 64, 48, HORIZONTAL); 
  for (int i = 0; i < overlays.length; i++)
  {  
    // sets the image for the button to be the same as the overlay itself
    overlayButtons.setImage(i, overlays[i]);
    // sets the colors to use for the outline
    // the inactive color is transparent so the border is invisible
    overlayButtons.buttons[i].setInactiveColor(color(255, 255, 255, 0));
    overlayButtons.buttons[i].setActiveColor(color(255));
  }

  tintButtons = new RadioButtons(tints.length, 100, height-50, 64, 48, HORIZONTAL); 
  for (int i = 0; i < tints.length; i++)
  {
    // sets the image for the button to be the same as the main image
    tintButtons.setImage(i, tintImages[i]);
    // set a tint for the button to be the same as tint i
    //tintButtons.buttons[i].setImageTint(tints[i]);
    // sets the colors to use for the outline
    // the inactive color is transparent so the border is invisible
    tintButtons.buttons[i].setInactiveColor(color(255, 0));
    tintButtons.buttons[i].setActiveColor(color(255));
  }


  rotateButton = new Button ("rotate", width-130, height-50, 36, 36);
  rotateButton.setImage(rotateLogo);
  fileButton = new Button ("file", width-90, height-50, 36, 36);
  fileButton.setImage(cameraLogo);
  saveButton = new Button ("Save", width-40, height-50, 36, 36);
}

void draw()
{
  background(100);

  File selection = selectedImage;
  if (selection != null) {
    selectedImage = null;
    PImage loaded = loadImage(selection.getAbsolutePath());
    if (loaded != null && loaded.width > 0) {
      originalImage = loaded;
      imageCenterX = width/2;
      angle = 0;
    }
  }
  drawPhoto();
  if (savePending) {
    String path = "exports/photo-" + System.currentTimeMillis() + ".png";
    saveFrame(path);
    println("Saved " + sketchPath(path));
    savePending = false;
  }
  if (displayGUI) drawControls();
}

void drawPhoto() {
  pushStyle();
  if (tintButtons.get() >= 0) tint(tints[tintButtons.get()]);
  float imageWidth = float(height) * originalImage.width / originalImage.height;
  imageMode(CENTER);
  pushMatrix();
  translate(imageCenterX, height/2);
  rotate(angle);
  image(originalImage, 0, 0, imageWidth, height);
  popMatrix();
  noTint();
  if (overlayButtons.get() >= 0) {
    image(overlays[overlayButtons.get()], width/2, height/2, width, height);
  }
  popStyle();
}

void drawControls() {
  pushStyle();
  fill(0, 128);
  noStroke();
  rect(0, height - 60, width, 60);
  tintButtons.display();
  overlayButtons.display();
  saveButton.display();
  fileButton.display();
  rotateButton.display();
  popStyle();
}

void mouseReleased() {
  if (displayGUI && mouseY > height - 60) {
    tintButtons.mouseReleased();
    overlayButtons.mouseReleased();
    if (saveButton.mouseReleased()) savePending = true;
    if (fileButton.mouseReleased()) selectInput("Choose an image", "imageSelected");
    if (rotateButton.mouseReleased()) angle += HALF_PI;
  }
  displayGUI = !displayGUI;
}

void mouseDragged() {
  imageCenterX += mouseX - pmouseX;
}
