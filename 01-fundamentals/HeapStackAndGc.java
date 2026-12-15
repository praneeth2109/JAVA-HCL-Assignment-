import java.util.ArrayList;
import java.util.List;

// Memory Management: stack frames, heap objects, garbage collection, avoiding string pitfalls

class HeapStackAndGc {

    static class Packet {
        byte[] buffer = new byte[1024 * 50]; // 50 KB
        int id;

        Packet(int id) {
            this.id = id;
        }
    }

    // Primitive inputs and local variables stay on the Stack
    static int multiply(int x, int y) {
        int product = x * y;
        return product;
    }

    public static void main(String[] args) {
        int area = multiply(12, 5); // stack values
        Packet p = new Packet(1);   // object lives on heap, 'p' reference on stack
        System.out.println("Area (stack): " + area + ", Packet ID (heap): " + p.id);

        Runtime rt = Runtime.getRuntime();
        long usedBefore = (rt.totalMemory() - rt.freeMemory()) / 1024;
        System.out.println("Used heap before loop (KB): " + usedBefore);

        List<Packet> cache = new ArrayList<>();
        for (int i = 0; i < 30; i++) {
            cache.add(new Packet(i));
        }
        long usedAfter = (rt.totalMemory() - rt.freeMemory()) / 1024;
        System.out.println("Used heap after objects (KB): " + usedAfter);

        // Clearing references allows Garbage Collector to reclaim heap space
        cache.clear();
        cache = null;
        p = null;
        System.gc();
        long usedAfterGc = (rt.totalMemory() - rt.freeMemory()) / 1024;
        System.out.println("Used heap after GC request (KB): " + usedAfterGc);

        // Use StringBuilder in loops to avoid creating many temporary String objects
        StringBuilder csv = new StringBuilder();
        for (int i = 1; i <= 4; i++) {
            csv.append("Row").append(i).append(",");
        }
        System.out.println("CSV output: " + csv);
    }
}
