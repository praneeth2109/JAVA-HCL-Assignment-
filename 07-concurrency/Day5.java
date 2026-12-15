// Worker order can vary. Only the final message waits for all three workers.
public class Day5 {
    public static void main(String[] args) throws Exception {

        Thread t1 = new Thread(() -> {
            System.out.println("Placing A order");
        });

        Thread t2 = new Thread(() -> {
            System.out.println("Confirm The order");
        });

        Thread t3 = new Thread(() -> {
            System.out.println("Your Order is ready");
        });

        t1.start();
        t2.start();
        t3.start();

        // Main thread waits for all three threads
        t1.join();
        t2.join();
        t3.join();

        System.out.println("Order Ready To Pick");
    }
}
