# Creative Processing Projects

Open a sketch in Processing 4.4.10, select Java mode and press Run. Choose the .pde file whose name matches its folder. Keep all adjacent Java and PDE tabs, data folders and code libraries together. Use the extracted source folders for the updated examples.

| Folder | Desktop sketches | What to try |
| --- | ---: | --- |
| [Week 1](Week1/README.md) | 5 | Draw with the mouse and play samples |
| [Week 2](Week2/Examples) | 8 | Animate image sequences, extract movie frames and mix audio |
| [Week 3](Week3/Examples/Week3) | 7 | Explore rotation, beat detection and frequency plots |
| [Week 4](Week4/Examples) | 2 | Run the physics and audio examples |
| [Week 5](Week5/Examples) | 2 | Experiment with widgets and edit a photo |
| [Week 6](Week6/Examples) | 4 | Build rhythms and control the synthesizer |
| [EfrinCreations](EfrinCreations) | 2 | Try DJsounds and Translation |
| [Templates](Templates) | 1 | Start with DesktopTemplate |

## Setup and controls

- **Audio** uses the included Maxim tabs and Java Sound. Select a working audio output before starting the sketch.
- **ImageSaver** requires [Processing Video](https://github.com/processing/processing-video/releases) 2.2.2. Install Video through the Processing library manager. Choose a movie to save displayed frames as numbered JPEGs under Animation_data in the sketch folder. Each run starts at movie0.jpg and can overwrite an earlier run.
- **AngryDroidsDesktop** uses the bundled BoxWrap2D JAR and a local Physics.java tab adapted for Processing 4 draw callbacks.
- **InstaSpamFinal** runs from source_code/InstaSpamFinal. Click to reveal the toolbar, use the camera button to choose a local image, drag to pan, and click Save to write a PNG under exports. The desktop editor keeps photos local.

The Android and browser variants, historical web exports and ZIP archives are separate from the desktop build. They require their original platforms and have not been tested with this setup.

## Check the desktop build

Run this PowerShell example from the repository root. Adjust the Processing installation and sketchbook paths for your machine.

```powershell
$app = 'C:\Program Files\Processing\app'
$video = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Processing\libraries\video\library\video.jar'
$cp = "$app\*;$app\resources\modes\java\mode\*"
& "$app\resources\jdk\bin\java.exe" -cp $cp tools/CheckSketches.java "$app\resources\core\library\core-4.4.10.jar" $video
```

The check processes PDE tabs with Processing's preprocessor and compiles each desktop sketch independently with the bundled JDK 17. It includes local Java tabs and code JARs. A successful run reports 31 passed and 0 failed. Playback, rendering and device interaction need separate runtime checks.
