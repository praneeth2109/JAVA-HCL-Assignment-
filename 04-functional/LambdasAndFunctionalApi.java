import java.util.Arrays;
import java.util.List;
import java.util.function.*;

// Functional Programming: lambda expressions, Predicate, Function, Consumer, Supplier, method references

class LambdasAndFunctionalApi {

    @FunctionalInterface
    interface TextFormatter {
        String format(String input);
    }

    static String addPrefix(String text) {
        return "[TAG] " + text;
    }

    public static void main(String[] args) {
        // Custom functional interface implemented via lambda
        TextFormatter shout = s -> s.trim().toUpperCase() + "!";
        System.out.println(shout.format("  hello java  "));

        // Predicate: returns true/false for a condition
        Predicate<String> notEmpty = s -> !s.isEmpty();
        Predicate<String> shortWord = s -> s.length() <= 5;
        System.out.println("'Code' valid and short: " + notEmpty.and(shortWord).test("Code"));

        // Function: converts input into another value
        Function<Double, Double> applyDiscount = price -> price * 0.90;
        System.out.println("Price after 10% off on 200: " + applyDiscount.apply(200.0));

        // Consumer: performs action without returning a result
        Consumer<Integer> printSquare = n -> System.out.println("Square of " + n + " is " + (n * n));
        printSquare.accept(6);

        // Supplier: produces a value with no input
        Supplier<String> defaultCode = () -> "PROMO2026";
        System.out.println("Generated code: " + defaultCode.get());

        // Method references
        List<String> modules = Arrays.asList("core", "streams", "jdbc");
        modules.stream()
               .map(LambdasAndFunctionalApi::addPrefix)
               .forEach(System.out::println);
    }
}
