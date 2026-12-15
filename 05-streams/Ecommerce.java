import java.util.*;
import java.util.stream.*;

public class Ecommerce {
    static class Order {
        int orderId;
        String customerName;
        String product;
        String category;
        double amount;
        String status;
        String city;

        Order(int orderId, String customerName, String product, String category, double amount, String status, String city) {
            this.orderId = orderId;
            this.customerName = customerName;
            this.product = product;
            this.category = category;
            this.amount = amount;
            this.status = status;
            this.city = city;
        }

        public String toString() {
            return "Order ID: " + orderId + ", Customer: " + customerName + ", Product: " + product + ", Category: " + category + ", Amount: " + amount + ", Status: " + status + ", City: " + city;
        }
    }

    public static void main(String[] args) {
        List<Order> orders = Arrays.asList(
            new Order(101, "Ravi", "Laptop", "Electronics", 55000, "Delivered", "Hyderabad"),
            new Order(102, "Raj", "Phone", "Electronics", 25000, "Pending", "Warangal"),
            new Order(103, "Kiran", "Shoes", "Fashion", 3000, "Delivered", "Hyderabad"),
            new Order(104, "Arjun", "Watch", "Fashion", 5000, "Cancelled", "Chennai")
        );

        System.out.println("Filtered Orders:");
        orders.stream()
              .filter(o -> o.amount > 5000 && o.status.equals("Delivered"))
              .forEach(o -> System.out.println(o));

        System.out.println("\nOrders Sorted by Amount:");
        orders.stream()
              .sorted((a, b) -> Double.compare(a.amount, b.amount))
              .forEach(o -> System.out.println(o));

        double highest = orders.stream()
                .mapToDouble(o -> o.amount)
                .max()
                .orElse(0);
        System.out.println("\nHighest Order Amount: " + highest);

        double lowest = orders.stream()
                .mapToDouble(o -> o.amount)
                .min()
                .orElse(0);
        System.out.println("Lowest Order Amount: " + lowest);

        double totalSales = orders.stream()
                .mapToDouble(o -> o.amount)
                .sum();
        System.out.println("Total Sales: " + totalSales);

        long totalOrders = orders.stream()
                .count();
        System.out.println("Total Number of Orders: " + totalOrders);

        System.out.println("\nOrders Grouped by Category:");
        Map<String, List<Order>> categoryGroups = orders.stream()
                .collect(Collectors.groupingBy(o -> o.category));

        categoryGroups.forEach((category, list) ->
                System.out.println(category + " : " + list));

        System.out.println("\nOrders Grouped by City:");
        Map<String, List<Order>> cityGroups = orders.stream()
                .collect(Collectors.groupingBy(o -> o.city));

        cityGroups.forEach((city, list) ->
                System.out.println(city + " : " + list));

        double average = orders.stream()
                .mapToDouble(o -> o.amount)
                .average()
                .orElse(0);
        System.out.println("\nAverage Order Amount: " + average);
    }
}
