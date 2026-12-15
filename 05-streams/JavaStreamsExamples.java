import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.Stream;

// Streams API: creating streams, intermediate & terminal ops, Collectors, parallel streams

class JavaStreamsExamples {

    static class Order {
        String category;
        double amount;

        Order(String category, double amount) {
            this.category = category;
            this.amount = amount;
        }

        String getCategory() { return category; }
        double getAmount() { return amount; }
    }

    public static void main(String[] args) {
        // Stream.of + filter + map + limit + collect
        List<String> topItems = Stream.of("pen", "notebook", "pencil", "marker", "pen")
                .distinct()
                .filter(item -> item.length() > 3)
                .map(String::toUpperCase)
                .limit(3)
                .collect(Collectors.toList());
        System.out.println("Filtered items: " + topItems);

        // Using reduce to compute total
        List<Integer> numbers = Arrays.asList(5, 10, 15, 20);
        int totalSum = numbers.stream().reduce(0, Integer::sum);
        System.out.println("Total sum via reduce: " + totalSum);

        // Grouping and summing with Collectors
        List<Order> orders = Arrays.asList(
                new Order("Books", 35.0),
                new Order("Electronics", 220.0),
                new Order("Books", 45.0),
                new Order("Electronics", 180.0)
        );

        Map<String, Double> totalByCategory = orders.stream()
                .collect(Collectors.groupingBy(
                        Order::getCategory,
                        Collectors.summingDouble(Order::getAmount)
                ));
        System.out.println("Total spend per category: " + totalByCategory);

        // Partitioning orders over $100
        Map<Boolean, Long> highValueCount = orders.stream()
                .collect(Collectors.partitioningBy(o -> o.getAmount() > 100, Collectors.counting()));
        System.out.println("Orders > 100 vs <= 100: " + highValueCount);

        // Parallel stream example
        long countEven = numbers.parallelStream().filter(n -> n % 2 == 0).count();
        System.out.println("Even count via parallelStream: " + countEven);
    }
}
