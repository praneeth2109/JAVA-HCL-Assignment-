// Java Platform Basics: understanding JDK, JRE, JVM and runtime details

class JvmBasics {
    public static void main(String[] args) {
        // JDK has tools like javac to write and compile Java code
        // JRE provides the libraries and JVM needed to run programs
        // JVM reads .class bytecode and converts it for your computer OS

        // Steps: Write .java code -> compile with javac -> get .class file -> run with java

        System.out.println("Runtime Name: " + System.getProperty("java.runtime.name"));
        System.out.println("Java Version: " + System.getProperty("java.version"));
        System.out.println("Vendor: " + System.getProperty("java.vendor"));
        System.out.println("OS Architecture: " + System.getProperty("os.arch"));

        // Inspecting current JVM heap usage
        Runtime runtime = Runtime.getRuntime();
        long toMb = 1024 * 1024;
        long total = runtime.totalMemory() / toMb;
        long free = runtime.freeMemory() / toMb;
        long used = total - free;

        System.out.println("Total Allocated Heap: " + total + " MB");
        System.out.println("Used Heap: " + used + " MB");
        System.out.println("Available Processors: " + runtime.availableProcessors());
    }
}
