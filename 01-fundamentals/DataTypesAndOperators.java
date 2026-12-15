import java.util.Arrays;

// Language Fundamentals: primitive types, constants, arrays, operators, type casting

class DataTypesAndOperators {
    public static void main(String[] args) {
        // All 8 primitive types
        byte smallNum = 45;
        short year = 2026;
        int qty = 5;
        long orderId = 9876543210L;
        float taxRate = 0.08f;
        double itemPrice = 249.50;
        char currency = '$';
        boolean inStock = true;

        System.out.println("Order #" + orderId + " in " + year + ", SmallNum: " + smallNum);
        System.out.println("Price: " + currency + itemPrice + ", Qty: " + qty + ", Tax: " + taxRate + ", Stock: " + inStock);

        // Constant value using final
        final double DELIVERY_FEE = 15.0;
        double subtotal = itemPrice * qty;
        subtotal += DELIVERY_FEE; // assignment operator
        System.out.println("Total with delivery: " + subtotal);

        // 1D and 2D arrays
        String[] cities = {"Delhi", "Mumbai", "Pune"};
        int[][] table = {{10, 20}, {30, 40}};
        System.out.println("Cities: " + Arrays.toString(cities));
        System.out.println("Table: " + Arrays.deepToString(table));

        // Relational, logical and ternary operators
        boolean freeShipping = (subtotal > 500) && inStock;
        String label = freeShipping ? "Eligible for Offer" : "Standard Order";
        System.out.println("Offer status: " + label);

        // Implicit widening (int -> long) and explicit narrowing (double -> int)
        long wideQty = qty;
        int roundedSubtotal = (int) subtotal;
        System.out.println("Widened qty: " + wideQty + ", Narrowed subtotal: " + roundedSubtotal);
    }
}
