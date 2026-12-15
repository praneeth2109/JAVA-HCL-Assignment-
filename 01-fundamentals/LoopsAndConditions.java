// Control Flow: conditions and loops with break and continue

class LoopsAndConditions {
    public static void main(String[] args) {
        // if-else-if chain for ticket pricing
        int visitorAge = 16;
        if (visitorAge < 12) {
            System.out.println("Child Ticket: $5");
        } else if (visitorAge < 60) {
            System.out.println("Adult Ticket: $12");
        } else {
            System.out.println("Senior Ticket: $8");
        }

        // switch for season lookup
        String month = "DEC";
        switch (month) {
            case "DEC":
            case "JAN":
                System.out.println("Season: Winter");
                break;
            case "APR":
            case "MAY":
                System.out.println("Season: Summer");
                break;
            default:
                System.out.println("Season: Moderate");
        }

        // while loop countdown
        int count = 3;
        System.out.print("Countdown: ");
        while (count > 0) {
            System.out.print(count + " ");
            count--;
        }
        System.out.println();

        // do-while executes body before checking condition
        int attempt = 1;
        do {
            System.out.println("Login check attempt #" + attempt);
            attempt++;
        } while (attempt <= 1);

        // for loop multiplication by 2
        System.out.print("Evens: ");
        for (int n = 1; n <= 4; n++) {
            System.out.print((n * 2) + " ");
        }
        System.out.println();

        // enhanced for loop over array
        int[] scores = {70, 85, 95};
        System.out.print("Scores: ");
        for (int s : scores) {
            System.out.print(s + " ");
        }
        System.out.println();

        // continue skips current step, break stops loop
        System.out.print("Skip odd numbers, stop after 8: ");
        for (int i = 1; i <= 12; i++) {
            if (i % 2 != 0) continue;
            if (i > 8) break;
            System.out.print(i + " ");
        }
        System.out.println();
    }
}
