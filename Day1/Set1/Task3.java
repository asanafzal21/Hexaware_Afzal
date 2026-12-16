
package com.example;

import java.util.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Task3 {

    static class Order {
        int orderId;
        int customerId;
        double amount;
        String createdAt;

        Order(int orderId, int customerId, double amount, String createdAt) {
            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }
    }

    static void findDuplicates(ArrayList<Order> orders) {

        HashSet<String> set = new HashSet<>();

        boolean found = false;

        for (Order o : orders) {

            LocalDateTime dateTime = LocalDateTime.parse(o.createdAt);

            String minute = dateTime.format(
                DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")
            );

            String key = o.customerId + "-" + o.amount + "-" + minute;

            if (set.contains(key)) {

                System.out.println("Duplicate Order Found:");
                System.out.println("Order ID: " + o.orderId);
                System.out.println("Customer ID: " + o.customerId);
                System.out.println("Amount: " + o.amount);
                System.out.println("Time: " + minute);

                found = true;

            } else {
                set.add(key);
            }
        }

        if (!found) {
            System.out.println("No duplicate orders found.");
        }
    }

    public static void main(String[] args) {

        ArrayList<Order> orders = new ArrayList<>();

        orders.add(new Order(101, 501, 2500, "2026-12-16T10:15:20"));
        orders.add(new Order(102, 502, 1500, "2026-12-16T10:15:40"));
        orders.add(new Order(103, 503, 3500, "2026-12-16T10:16:10"));
        orders.add(new Order(104, 501, 2500, "2026-12-16T10:15:50"));
        orders.add(new Order(105, 504, 500, "2026-12-16T10:17:00"));
        orders.add(new Order(106, 505, 4500, "2026-12-16T10:18:00"));

        System.out.println("DUPLICATE ORDER DETECTION");

        findDuplicates(orders);
    }
}



// output



// DUPLICATE ORDER DETECTION
// Duplicate Order Found:
// Order ID: 104
// Customer ID: 501
// Amount: 2500.0
// Time: 2026-12-16 10:15
