import java.util.*;

// Core Java Mini Project: simple store inventory using OOP, custom exceptions, and collections

class JavaBasicsMiniProject {

    static class DuplicateSkuException extends Exception {
        DuplicateSkuException(String msg) { super(msg); }
    }

    static class OutOfStockException extends RuntimeException {
        OutOfStockException(String msg) { super(msg); }
    }

    static class StoreItem implements Comparable<StoreItem> {
        private String sku;
        private String title;
        private int stock;
        private double price;

        StoreItem(String sku, String title, int stock, double price) {
            if (price < 0 || stock < 0) {
                throw new IllegalArgumentException("Price and stock cannot be negative");
            }
            this.sku = sku;
            this.title = title;
            this.stock = stock;
            this.price = price;
        }

        public String getSku() { return sku; }
        public String getTitle() { return title; }
        public int getStock() { return stock; }
        public double getPrice() { return price; }

        public void reduceStock(int count) {
            if (count > stock) {
                throw new OutOfStockException("Not enough stock for " + title + ". Available: " + stock);
            }
            stock -= count;
        }

        @Override
        public int compareTo(StoreItem other) {
            return this.sku.compareTo(other.sku);
        }

        @Override
        public String toString() {
            return sku + " - " + title + " (Stock: " + stock + ", $" + price + ")";
        }
    }

    static class Inventory {
        private Map<String, StoreItem> catalog = new HashMap<>();

        void registerItem(StoreItem item) throws DuplicateSkuException {
            if (catalog.containsKey(item.getSku())) {
                throw new DuplicateSkuException("SKU already exists: " + item.getSku());
            }
            catalog.put(item.getSku(), item);
        }

        void sellItem(String sku, int qty) {
            StoreItem item = catalog.get(sku);
            if (item == null) {
                throw new NoSuchElementException("SKU not found: " + sku);
            }
            item.reduceStock(qty);
            System.out.println("Sold " + qty + " x " + item.getTitle());
        }

        List<StoreItem> listSortedByPrice() {
            List<StoreItem> items = new ArrayList<>(catalog.values());
            items.sort((a, b) -> Double.compare(a.getPrice(), b.getPrice()));
            return items;
        }
    }

    public static void main(String[] args) {
        Inventory store = new Inventory();

        try {
            store.registerItem(new StoreItem("SKU-02", "USB Hub", 10, 29.0));
            store.registerItem(new StoreItem("SKU-01", "Webcam", 4, 75.0));
            store.registerItem(new StoreItem("SKU-03", "Headset", 8, 55.0));
            store.registerItem(new StoreItem("SKU-01", "Duplicate", 1, 10.0));
        } catch (DuplicateSkuException e) {
            System.out.println("Checked error: " + e.getMessage());
        }

        store.sellItem("SKU-02", 2);

        try {
            store.sellItem("SKU-01", 10);
        } catch (OutOfStockException e) {
            System.out.println("Stock error: " + e.getMessage());
        }

        System.out.println("Catalog sorted by price:");
        for (StoreItem item : store.listSortedByPrice()) {
            System.out.println(" * " + item);
        }
    }
}
