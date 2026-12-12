package io.github.sample.textstatistics;

/** Command-line entry point for the text statistics application. */
public final class TextStatisticsApp {
    private TextStatisticsApp() {
    }

    public static void main(String[] args) {
        if (args.length == 0) {
            System.out.println("Usage: java -jar text-statistics-1.0.0.jar \"text to analyze\"");
            return;
        }

        String text = String.join(" ", args);
        TextStatistics.Result result = TextStatistics.analyze(text);

        System.out.println("Characters: " + result.characters());
        System.out.println("Words: " + result.words());
        System.out.println("Unique words: " + result.uniqueWords());
    }
}
