import java.io.*;
import java.nio.file.*;
import java.util.*;
import javax.tools.ToolProvider;
import processing.mode.java.preproc.PdePreprocessor;

class CheckSketches {
  public static void main(String[] args) throws Exception {
    processing.app.Preferences.skipInit();
    Path temp = Files.createTempDirectory("processing-check-");
    int passed = 0, failed = 0;
    try (var files = Files.walk(Path.of("."))) {
      for (Path main : files.filter(p -> p.toString().endsWith(".pde")).sorted().toList()) {
        Path dir = main.getParent();
        String name = dir.getFileName().toString();
        if (!main.getFileName().toString().equalsIgnoreCase(name + ".pde")
            || name.matches("(?i).*(android|javascript|AudioJS).*")) continue;
        if (!main.getFileName().toString().equals(name + ".pde")) {
          System.err.println("Filename case mismatch " + main);
          failed++;
          continue;
        }
        Path out = Files.createTempDirectory(temp, name);
        StringBuilder source = new StringBuilder(Files.readString(main));
        List<String> classpath = new ArrayList<>(Arrays.asList(args));
        List<String> options = new ArrayList<>(List.of("-proc:none", "-encoding", "UTF-8",
            "-d", out.toString()));
        try (var tabs = Files.list(dir)) {
          for (Path tab : tabs.sorted().toList()) {
            if (tab.toString().endsWith(".java")) options.add(tab.toString());
            if (!tab.equals(main) && tab.toString().endsWith(".pde"))
              source.append("\n").append(Files.readString(tab));
          }
        }
        Path code = dir.resolve("code");
        if (Files.isDirectory(code)) {
          try (var jars = Files.list(code)) {
            for (Path jar : jars.filter(p -> p.toString().endsWith(".jar")).toList())
              classpath.add(jar.toString());
          }
        }
        Path java = out.resolve(name + ".java");
        boolean ok = true;
        try (var writer = Files.newBufferedWriter(java)) {
          var result = PdePreprocessor.builderFor(name).setTabSize(2).build().write(writer, source + "\n");
          for (var issue : result.getPreprocessIssues()) {
            System.err.println(name + " line " + issue.getLine() + " " + issue.getMsg());
            ok = false;
          }
        }
        options.addAll(List.of("-classpath", String.join(File.pathSeparator, classpath), java.toString()));
        if (ok && ToolProvider.getSystemJavaCompiler().run(null, null, null, options.toArray(String[]::new)) == 0)
          passed++;
        else {
          System.err.println("FAILED " + dir);
          failed++;
        }
      }
    }
    try (var generated = Files.walk(temp)) {
      for (Path path : generated.sorted(Comparator.reverseOrder()).toList()) Files.delete(path);
    }
    System.out.println(passed + " passed, " + failed + " failed");
    if (failed > 0 || passed == 0) System.exit(1);
  }
}
