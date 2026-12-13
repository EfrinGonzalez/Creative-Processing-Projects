import javax.sound.sampled.AudioFormat;
import javax.sound.sampled.LineUnavailableException;
import javax.sound.sampled.SourceDataLine;

// Processing 4.4.10 treats "open" as a keyword in PDE tabs.
final class AudioOutput {
  static void openLine(SourceDataLine line, AudioFormat format, int bufferBytes)
      throws LineUnavailableException {
    line.open(format, bufferBytes);
  }
}
