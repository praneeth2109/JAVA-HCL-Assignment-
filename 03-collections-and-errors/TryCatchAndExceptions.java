// Exception Handling: try-catch-finally, custom exceptions, throw and throws

class TryCatchAndExceptions {

    // Checked custom exception (caller must handle or declare)
    static class SoldOutException extends Exception {
        SoldOutException(String message) {
            super(message);
        }
    }

    // Unchecked custom exception (runtime)
    static class InvalidSeatCountException extends RuntimeException {
        InvalidSeatCountException(String message) {
            super(message);
        }
    }

    static void bookSeats(int available, int requested) throws SoldOutException {
        if (requested <= 0) {
            throw new InvalidSeatCountException("Seat count must be at least 1");
        }
        if (requested > available) {
            throw new SoldOutException("Only " + available + " seats left, cannot book " + requested);
        }
        System.out.println("Booked " + requested + " seats. Left: " + (available - requested));
    }

    public static void main(String[] args) {
        // Handling array index out of bounds with finally
        try {
            int[] nums = {10, 20};
            System.out.println(nums[5]);
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Caught array error: invalid index accessed");
        } finally {
            System.out.println("Cleanup completed inside finally.");
        }

        // Handling checked exception
        try {
            bookSeats(5, 3);
            bookSeats(2, 4);
        } catch (SoldOutException e) {
            System.out.println("Booking failed: " + e.getMessage());
        }

        // Handling unchecked exception
        try {
            bookSeats(5, 0);
        } catch (InvalidSeatCountException | SoldOutException e) {
            System.out.println("Input error: " + e.getMessage());
        }
    }
}
