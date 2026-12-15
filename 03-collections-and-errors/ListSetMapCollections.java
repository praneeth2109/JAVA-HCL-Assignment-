import java.util.*;

// Collections Framework: List, Set, Map, Queue, Comparable, Comparator, Iterator

class ListSetMapCollections {

    static class Book implements Comparable<Book> {
        String title;
        int pages;

        Book(String title, int pages) {
            this.title = title;
            this.pages = pages;
        }

        // Natural order by book title alphabetically
        @Override
        public int compareTo(Book other) {
            return this.title.compareTo(other.title);
        }

        @Override
        public String toString() {
            return title + " (" + pages + "p)";
        }
    }

    public static void main(String[] args) {
        // ArrayList vs LinkedList
        List<String> colors = new ArrayList<>(Arrays.asList("Red", "Blue", "Green"));
        LinkedList<String> queueList = new LinkedList<>(colors);
        queueList.addLast("Yellow");
        System.out.println("ArrayList: " + colors + ", Second item: " + colors.get(1));
        System.out.println("LinkedList: " + queueList);

        // HashSet vs TreeSet
        Set<Integer> hashNumbers = new HashSet<>(Arrays.asList(50, 10, 30, 10));
        Set<Integer> sortedNumbers = new TreeSet<>(hashNumbers);
        System.out.println("HashSet (unique): " + hashNumbers);
        System.out.println("TreeSet (unique & sorted): " + sortedNumbers);

        // HashMap vs TreeMap
        Map<String, String> codes = new HashMap<>();
        codes.put("US", "United States");
        codes.put("IN", "India");
        codes.put("JP", "Japan");
        Map<String, String> sortedCodes = new TreeMap<>(codes);
        System.out.println("HashMap: " + codes);
        System.out.println("TreeMap (sorted keys): " + sortedCodes);

        // PriorityQueue
        Queue<String> tasks = new PriorityQueue<>(Arrays.asList("Low", "High", "Medium"));
        System.out.print("PriorityQueue alphabetical poll: ");
        while (!tasks.isEmpty()) {
            System.out.print(tasks.poll() + " ");
        }
        System.out.println();

        // Comparable vs Comparator
        List<Book> shelf = new ArrayList<>(Arrays.asList(
                new Book("Spring Action", 450),
                new Book("Clean Code", 380),
                new Book("Java Basics", 300)
        ));
        Collections.sort(shelf); // uses Comparable (title)
        System.out.println("Sorted by title: " + shelf);

        shelf.sort((b1, b2) -> Integer.compare(b1.pages, b2.pages)); // uses Comparator (pages)
        System.out.println("Sorted by pages: " + shelf);

        // Removing element safely with Iterator
        Iterator<String> it = colors.iterator();
        while (it.hasNext()) {
            if ("Blue".equals(it.next())) {
                it.remove();
            }
        }
        System.out.println("Colors after removing Blue: " + colors);
    }
}
