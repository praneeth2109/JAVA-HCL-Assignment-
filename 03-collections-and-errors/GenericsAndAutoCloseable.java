import java.util.Arrays;
import java.util.List;

// Generics & Try-With-Resources: generic pair, bounded type, wildcard, AutoCloseable

class GenericsAndAutoCloseable {

    // Generic class with two type parameters
    static class Pair<K, V> {
        private K key;
        private V value;

        Pair(K key, V value) {
            this.key = key;
            this.value = value;
        }

        public K getKey() { return key; }
        public V getValue() { return value; }
    }

    // Bounded generic type accepting only Number subclasses
    static class NumberHelper<T extends Number> {
        private T value;
        NumberHelper(T value) { this.value = value; }
        double half() { return value.doubleValue() / 2.0; }
    }

    // Generic method
    static <T> void showItem(T item) {
        System.out.println("Item value: " + item);
    }

    // Upper-bounded wildcard (? extends Number)
    static double average(List<? extends Number> list) {
        double total = 0;
        for (Number n : list) {
            total += n.doubleValue();
        }
        return list.isEmpty() ? 0 : total / list.size();
    }

    // Resource implementing AutoCloseable
    static class FileSession implements AutoCloseable {
        void readData() {
            System.out.println("Reading lines from file...");
        }

        @Override
        public void close() {
            System.out.println("FileSession closed automatically.");
        }
    }

    public static void main(String[] args) {
        Pair<Integer, String> user = new Pair<>(10, "Meera");
        System.out.println("Pair: " + user.getKey() + " -> " + user.getValue());

        NumberHelper<Double> nh = new NumberHelper<>(50.0);
        System.out.println("Half value: " + nh.half());

        showItem("Generic Method Call");

        System.out.println("Average ints: " + average(Arrays.asList(10, 20, 30)));
        System.out.println("Average floats: " + average(Arrays.asList(2.5f, 3.5f)));

        // try-with-resources guarantees close() runs at end of block
        try (FileSession fs = new FileSession()) {
            fs.readData();
        }
    }
}
