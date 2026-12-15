// Inheritance & Polymorphism: abstract classes, interfaces, overloading, overriding

class InheritanceAndInterfaces {

    // Interface for devices that can connect to Wi-Fi
    interface SmartConnect {
        void connectWifi(String network);
    }

    // Abstract parent class
    static abstract class Appliance {
        String brandName;

        Appliance(String brandName) {
            this.brandName = brandName;
        }

        abstract void turnOn();

        void turnOff() {
            System.out.println(brandName + " powered off.");
        }
    }

    // Child class extending Appliance and implementing SmartConnect
    static class SmartTV extends Appliance implements SmartConnect {
        SmartTV(String brandName) {
            super(brandName);
        }

        // Overriding parent abstract method (runtime polymorphism)
        @Override
        void turnOn() {
            System.out.println(brandName + " SmartTV screen is now ON.");
        }

        @Override
        public void connectWifi(String network) {
            System.out.println(brandName + " connected to Wi-Fi: " + network);
        }
    }

    // Method overloading: same name, different input parameters
    static class Printer {
        void show(String text) {
            System.out.println("Text: " + text);
        }

        void show(int number) {
            System.out.println("Number: " + number);
        }

        void show(String label, double value) {
            System.out.println(label + ": " + value);
        }
    }

    public static void main(String[] args) {
        // Overloading example
        Printer p = new Printer();
        p.show("Hello");
        p.show(100);
        p.show("Price", 499.99);

        // Runtime polymorphism using parent reference
        Appliance tv = new SmartTV("Sony");
        tv.turnOn();
        tv.turnOff();

        // Using interface reference
        SmartConnect smart = new SmartTV("LG");
        smart.connectWifi("Home_5G");
    }
}
