// Java 9 to 21 Key Features: var, switch expressions, text blocks, records, sealed classes, pattern matching

class ModernJavaSyntax {

    // Sealed interface limits which classes can implement it (Java 17)
    sealed interface Shape permits Circle, Rectangle {}

    // Records auto-generate constructor, getters, equals, hashCode, toString (Java 16)
    record Circle(double radius) implements Shape {}
    record Rectangle(double width, double height) implements Shape {}

    // Pattern matching in switch (Java 21)
    static double calculateArea(Shape shape) {
        return switch (shape) {
            case Circle c    -> Math.PI * c.radius() * c.radius();
            case Rectangle r -> r.width() * r.height();
        };
    }

    public static void main(String[] args) {
        // var infers local variable type automatically (Java 10)
        var language = "Java";
        var release = 21;
        System.out.println("Learning " + language + " " + release);

        // Switch expression returning a value cleanly (Java 14)
        var statusCode = 404;
        String message = switch (statusCode) {
            case 200 -> "OK";
            case 404 -> "Not Found";
            case 500 -> "Server Error";
            default  -> "Other Status";
        };
        System.out.println("HTTP " + statusCode + " -> " + message);

        // Text block for multi-line strings (Java 15)
        String html = """
                <html>
                  <body><h1>Modern Java</h1></body>
                </html>
                """;
        System.out.println("HTML snippet:\n" + html);

        // Using sealed + record + pattern matching switch
        Shape s1 = new Circle(3.0);
        Shape s2 = new Rectangle(4.0, 5.0);
        System.out.printf("Circle area: %.2f%n", calculateArea(s1));
        System.out.printf("Rectangle area: %.2f%n", calculateArea(s2));

        // Pattern matching for instanceof (Java 16)
        Object data = "Pattern Match Demo";
        if (data instanceof String text && text.contains("Demo")) {
            System.out.println("Matched string: " + text.toUpperCase());
        }
    }
}
