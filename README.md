# Java practice · HCL assignments
## Topic guide

| Topic | Programs and exercises |
| --- | --- |
| [01 · Fundamentals](01-fundamentals/) | JVM, memory management, types, operators and control flow |
| [02 · Object-oriented Java](02-oop/) | Constructors, encapsulation, inheritance and interfaces |
| [03 · Collections and error handling](03-collections-and-errors/) | Lists, sets, maps, generics, resource cleanup and exceptions |
| [04 · Functional interfaces](04-functional/) | [Day 1 attendance](04-functional/Day1.java), [Day 2 billing](04-functional/Day2.java) and lambda examples |
| [05 · Streams](05-streams/) | [Day 3 orders](05-streams/Day3.java), [four-order example](05-streams/Ecommerce.java), filtering, sorting and collectors |
| [06 · Modern Java](06-modern-java/) | Records, sealed types, pattern matching, dates and Optional |
| [07 · Concurrency](07-concurrency/) | [Day 5 thread start and join](07-concurrency/Day5.java), executors, Future and CompletableFuture |
| [08 · Inventory](08-inventory/) | Stock validation, custom exceptions and catalog sorting |

The three assignment briefs sit beside their solutions as `.text` files.



## Three examples to explore

| Example | Design decision | Result to check |
| --- | --- | --- |
| [Store inventory](08-inventory/JavaBasicsMiniProject.java) | Handle duplicate SKUs and insufficient stock separately. Sort the catalog by price. | Selling two USB hubs leaves eight. A rejected webcam sale leaves all four in stock. |
| [Order analysis](05-streams/Day3.java) | Use one summary for count, total and average. Reuse a grouping method for cities and categories. | Ten orders total ₹1,88,500. Four delivered orders exceed ₹10,000 each. |
| [Trip pricing](07-concurrency/AsyncFutureAndThreads.java) | Combine two simulated price calculations with `CompletableFuture.thenCombine`. | A $320 flight and a $180 hotel produce a $500 total. |

## Run an example

From the repository root, use a **JDK 21** installation. Each command runs a standalone program with built-in sample data.

```sh
java 08-inventory/JavaBasicsMiniProject.java
java 05-streams/Day3.java
java 07-concurrency/AsyncFutureAndThreads.java
```




