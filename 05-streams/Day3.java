import java.util.*;
import java.util.function.Function;
import static java.util.stream.Collectors.*;

// Exercise reference: https://github.com/prudhvikumarmiriyala/hcl/blob/main/Day3.java
public class Day3 {
    static final class Purchase {
        final int id, rupees;
        final String buyer, item, department, state, city;

        Purchase(int id, String buyer, String item, String department,
                 int rupees, String state, String city) {
            this.id = id;
            this.buyer = buyer;
            this.item = item;
            this.department = department;
            this.rupees = rupees;
            this.state = state;
            this.city = city;
        }

        public String toString() {
            return String.format("#%d | %s | %s | %s | Rs %d | %s | %s",
                    id, buyer, item, department, rupees, state, city);
        }
    }

    static void printGroups(List<Purchase> data, Function<Purchase, String> key) {
        data.stream().collect(groupingBy(key, TreeMap::new, toList()))
            .forEach((label, rows) -> {
                System.out.println(label);
                rows.forEach(System.out::println);
            });
    }

    public static void main(String[] args) {
        List<Purchase> purchases = Arrays.asList(
            new Purchase(101, "Praneeth", "Laptop", "Electronics", 55000, "Delivered", "Hyderabad"),
            new Purchase(102, "Nitya", "Mobile", "Electronics", 25000, "Pending", "Vijayawada"),
            new Purchase(103, "Harsha", "Shoes", "Fashion", 3000, "Delivered", "Chennai"),
            new Purchase(104, "Meghana", "Watch", "Fashion", 5000, "Cancelled", "Hyderabad"),
            new Purchase(105, "Vamsi", "Tablet", "Electronics", 30000, "Delivered", "Bangalore"),
            new Purchase(106, "Divya", "Chair", "Furniture", 8000, "Pending", "Chennai"),
            new Purchase(107, "Nikhil", "Sofa", "Furniture", 45000, "Delivered", "Hyderabad"),
            new Purchase(108, "Ananya", "Headphones", "Electronics", 4000, "Delivered", "Vijayawada"),
            new Purchase(109, "Charan", "T-Shirt", "Fashion", 1500, "Pending", "Bangalore"),
            new Purchase(110, "Keerthi", "Table", "Furniture", 12000, "Delivered", "Chennai")
        );

        Comparator<Purchase> byPrice = Comparator.comparingInt(p -> p.rupees);
        System.out.println("1. Delivered orders above Rs 10000");
        purchases.stream().filter(p -> p.rupees > 10000 && p.state.equals("Delivered"))
                 .forEach(System.out::println);

        System.out.println("2. Orders by increasing price");
        purchases.stream().sorted(byPrice).forEach(System.out::println);
        System.out.println("3. Highest order");
        purchases.stream().max(byPrice).ifPresent(System.out::println);
        System.out.println("4. Lowest order");
        purchases.stream().min(byPrice).ifPresent(System.out::println);

        // All statuses count toward order value, including cancelled orders.
        IntSummaryStatistics stats = purchases.stream().mapToInt(p -> p.rupees).summaryStatistics();
        System.out.println("5. Total order value (all statuses): Rs " + stats.getSum());
        System.out.println("6. Order count: " + stats.getCount());
        System.out.println("7. Orders by category");
        printGroups(purchases, p -> p.department);
        System.out.println("8. Orders by city");
        printGroups(purchases, p -> p.city);
        System.out.println("9. Average order value: Rs " + stats.getAverage());
        System.out.println("10. Order value by category");
        purchases.stream().collect(groupingBy(p -> p.department, TreeMap::new,
                                               summingLong(p -> p.rupees)))
                 .forEach((name, total) -> System.out.println(name + " = Rs " + total));
    }
}
