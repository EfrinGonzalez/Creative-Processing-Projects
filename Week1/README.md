# Week 1 in Processing 4

The five desktop sketches were preprocessed with Processing 4.4.10 and compiled with its bundled OpenJDK 17.0.8.1 on Windows. The original desktop IDE version is unspecified.

Select Java mode, open the linked main file in Processing, and press Run. Keep each sketch folder intact, including its tabs and data directory. Both audio examples include Maxim and use Java Sound, so no additional audio library is needed.

| Sketch | What to try |
| --- | --- |
| [GraphicsExampleCode1](Examples/GraphicsExampleCode1/GraphicsExampleCode1.pde) | Compare the fills, borders and positions of the rectangles. |
| [GraphicsExampleCode2](Examples/GraphicsExampleCode2/GraphicsExampleCode2.pde) | Drag to draw a continuous line. |
| [MouseSquare](Examples/MouseSquare/MouseSquare.pde) | Drag to draw overlapping rectangles. |
| [IntroToAudio](Examples/Samples_IntroToAudio/IntroToAudio/IntroToAudio/IntroToAudio.pde) | Hold the mouse button to play the beat once. Release to stop and press again to restart. |
| [SonicPainterDesktop](Examples/SonicPainterDesktop/SonicPainterDesktop/SonicPainterDesktop.pde) | Drag to paint mirrored strokes and control the sound. Release to fade the second sound. The background loop continues until you stop the sketch. |

The AudioOutput.java tab in each audio sketch keeps the Java Sound open call outside the PDE parser. If audio output is unavailable, check the Processing console and restart the sketch after selecting a working output device.

The Android and JavaScript examples and web exports are historical variants. The bundled Processing.js files report version 1.4.1. These variants were outside the Java mode build check.
