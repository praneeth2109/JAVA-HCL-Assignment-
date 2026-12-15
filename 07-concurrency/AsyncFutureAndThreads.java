import java.util.concurrent.*;

// Concurrency Essentials: ExecutorService, Callable, Future, and CompletableFuture

class AsyncFutureAndThreads {
    public static void main(String[] args) throws Exception {
        // Callable returns a result unlike Runnable
        ExecutorService service = Executors.newSingleThreadExecutor();

        Callable<Integer> sumJob = () -> {
            int sum = 0;
            for (int i = 1; i <= 10; i++) {
                sum += i;
            }
            return sum;
        };

        Future<Integer> futureSum = service.submit(sumJob);
        System.out.println("Submitted sum job to background thread...");
        System.out.println("Future result (1 to 10 sum): " + futureSum.get());
        service.shutdown();

        // CompletableFuture: non-blocking async flow
        CompletableFuture<String> greetingTask = CompletableFuture.supplyAsync(() -> "Dinesh")
                .thenApply(user -> "Hi " + user + ", async task complete!");

        // Combining two async results (flight + hotel price)
        CompletableFuture<Double> flightCost = CompletableFuture.supplyAsync(() -> 320.0);
        CompletableFuture<Double> hotelCost = CompletableFuture.supplyAsync(() -> 180.0);

        CompletableFuture<Double> tripTotal = flightCost.thenCombine(
                hotelCost,
                (flight, hotel) -> flight + hotel
        );

        System.out.println(greetingTask.join());
        System.out.println("Total trip cost: $" + tripTotal.join());
    }
}
