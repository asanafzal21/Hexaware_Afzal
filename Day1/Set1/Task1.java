
package com.example;

import java.io.*;
import java.util.*;

public class Task1 {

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

    static ArrayList<Order> orders = new ArrayList<>();

    static void loadOrders() {

        try {
            BufferedReader br = new BufferedReader(new FileReader("orders.csv"));

            String line;

            while ((line = br.readLine()) != null) {

                line = line.trim();

                if (line.isEmpty()) {
                    continue;
                }

                String[] data = line.split(",");

                if (data[0].trim().equalsIgnoreCase("orderId")) {
                    continue;
                }

                if (data.length != 4) {
                    continue;
                }

                int orderId = Integer.parseInt(data[0].trim());
                int customerId = Integer.parseInt(data[1].trim());
                double amount = Double.parseDouble(data[2].trim());
                String createdAt = data[3].trim();

                orders.add(new Order(orderId, customerId, amount, createdAt));
            }

            br.close();

            System.out.println("Orders loaded successfully!");

        } catch (Exception e) {
            System.out.println("Error loading file: " + e.getMessage());
        }
    }

    static Order linearSearch(int id) {

        for (Order o : orders) {
            if (o.orderId == id) {
                return o;
            }
        }

        return null;
    }

    static Order binarySearch(ArrayList<Order> list, int id) {

        int low = 0;
        int high = list.size() - 1;

        while (low <= high) {

            int mid = (low + high) / 2;

            if (list.get(mid).orderId == id) {
                return list.get(mid);
            }

            if (list.get(mid).orderId < id) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return null;
    }

    public static void main(String[] args) {

        loadOrders();

        if (orders.isEmpty()) {
            System.out.println("No orders found. Check orders.csv.");
            return;
        }

        int searchId = 105;

        long start = System.nanoTime();

        Order result1 = linearSearch(searchId);

        long end = System.nanoTime();

        System.out.println("\nLINEAR SEARCH");

        if (result1 != null) {
            System.out.println("Order Found: " + result1.orderId);
            System.out.println("Customer ID: " + result1.customerId);
            System.out.println("Amount: " + result1.amount);
        } else {
            System.out.println("Order not found");
        }

        System.out.println("Time: " + (end - start) + " ns");

        ArrayList<Order> sortedOrders = new ArrayList<>(orders);

        sortedOrders.sort(Comparator.comparingInt(o -> o.orderId));

        start = System.nanoTime();

        Order result2 = binarySearch(sortedOrders, searchId);

        end = System.nanoTime();

        System.out.println("\nBINARY SEARCH");

        if (result2 != null) {
            System.out.println("Order Found: " + result2.orderId);
            System.out.println("Customer ID: " + result2.customerId);
            System.out.println("Amount: " + result2.amount);
        } else {
            System.out.println("Order not found");
        }

        System.out.println("Time: " + (end - start) + " ns");
    }
}



// output



// LINEAR SEARCH
// Order Found: 105
// Customer ID: 504
// Amount: 500.0
// Time: 60200 ns

// BINARY SEARCH
// Order Found: 105
// Customer ID: 504
// Amount: 500.0
// Time: 7900 ns
