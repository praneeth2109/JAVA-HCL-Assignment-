import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.Optional;

// Optional & Date/Time API: null-safe coding with Optional and java.time date/time utilities

class OptionalAndLocalDate {

    static Optional<String> getPromoCode(String plan) {
        if ("PRO".equalsIgnoreCase(plan)) {
            return Optional.of("SAVE20");
        }
        return Optional.empty();
    }

    public static void main(String[] args) {
        // Optional prevents NullPointerException cleanly
        String code = getPromoCode("PRO")
                .filter(c -> c.startsWith("SAVE"))
                .orElse("NONE");
        System.out.println("PRO plan promo: " + code);

        String freeCode = getPromoCode("FREE").orElseGet(() -> "NO_DISCOUNT");
        System.out.println("FREE plan promo: " + freeCode);

        // java.time date and time operations
        LocalDate today = LocalDate.now();
        LocalDate deadline = today.plusWeeks(2);
        System.out.println("Today: " + today + ", Deadline (+2 weeks): " + deadline);

        LocalTime meeting = LocalTime.of(14, 30);
        LocalDateTime schedule = LocalDateTime.of(today, meeting);
        System.out.println("Meeting formatted: " + schedule.format(DateTimeFormatter.ofPattern("MMM dd, yyyy hh:mm a")));

        // Period (days/months/years) and Duration (hours/minutes/seconds)
        Period daysBetween = Period.between(today, deadline);
        System.out.println("Days until deadline: " + daysBetween.getDays());

        Duration callLength = Duration.between(LocalTime.of(10, 0), LocalTime.of(10, 45));
        System.out.println("Call duration (mins): " + callLength.toMinutes());

        // Timezones
        ZonedDateTime nyTime = ZonedDateTime.now(ZoneId.of("America/New_York"));
        ZonedDateTime tokyoTime = nyTime.withZoneSameInstant(ZoneId.of("Asia/Tokyo"));
        System.out.println("New York time: " + nyTime.toLocalTime());
        System.out.println("Tokyo time: " + tokyoTime.toLocalTime());
    }
}
