
package com.example;

import java.util.*;

public class Task2 {

    static class Order {
        int orderId;
        double amount;

        Order(int orderId, double amount) {
            this.orderId = orderId;
            this.amount = amount;
        }

        public String toString() {
            return "Order ID: " + orderId + " Amount: " + amount;
        }
    }

    static void display(ArrayList<Order> orders) {
        for (Order o : orders) {
            System.out.println(o);
        }
    }

    static void bubbleSort(ArrayList<Order> orders) {

        int n = orders.size();

        for (int i = 0; i < n - 1; i++) {

            for (int j = 0; j < n - i - 1; j++) {

                if (orders.get(j).amount < orders.get(j + 1).amount) {

                    Order temp = orders.get(j);
                    orders.set(j, orders.get(j + 1));
                    orders.set(j + 1, temp);
                }
            }

            if (i < 3) {
                System.out.println("\nPass " + (i + 1));
                display(orders);
            }
        }
    }

    static void mergeSort(ArrayList<Order> orders) {

        if (orders.size() <= 1) {
            return;
        }

        int mid = orders.size() / 2;

        ArrayList<Order> left = new ArrayList<>(orders.subList(0, mid));
        ArrayList<Order> right = new ArrayList<>(orders.subList(mid, orders.size()));

        mergeSort(left);
        mergeSort(right);

        merge(orders, left, right);
    }

    static void merge(ArrayList<Order> orders,
                      ArrayList<Order> left,
                      ArrayList<Order> right) {

        int i = 0;
        int j = 0;
        int k = 0;

        while (i < left.size() && j < right.size()) {

            if (left.get(i).amount >= right.get(j).amount) {
                orders.set(k++, left.get(i++));
            } else {
                orders.set(k++, right.get(j++));
            }
        }

        while (i < left.size()) {
            orders.set(k++, left.get(i++));
        }

        while (j < right.size()) {
            orders.set(k++, right.get(j++));
        }
    }

    public static void main(String[] args) {

        ArrayList<Order> orders = new ArrayList<>();

        orders.add(new Order(101, 2500));
        orders.add(new Order(102, 1500));
        orders.add(new Order(103, 3500));
        orders.add(new Order(104, 2500));
        orders.add(new Order(105, 500));
        orders.add(new Order(106, 4500));
        orders.add(new Order(107, 2000));
        orders.add(new Order(108, 3000));

        ArrayList<Order> bubbleList = new ArrayList<>(orders);
        ArrayList<Order> mergeList = new ArrayList<>(orders);
        ArrayList<Order> builtInList = new ArrayList<>(orders);

        System.out.println("BUBBLE SORT");

        long start = System.nanoTime();

        bubbleSort(bubbleList);

        long end = System.nanoTime();

        System.out.println("\nBubble Sort Time: " + (end - start) + " ns");

        System.out.println("\nMERGE SORT");

        start = System.nanoTime();

        mergeSort(mergeList);

        end = System.nanoTime();

        display(mergeList);

        System.out.println("\nMerge Sort Time: " + (end - start) + " ns");

        System.out.println("\nBUILT-IN SORT");

        start = System.nanoTime();

        builtInList.sort(
            Comparator.comparingDouble((Order o) -> o.amount).reversed()
        );

        end = System.nanoTime();

        display(builtInList);

        System.out.println("\nBuilt-in Sort Time: " + (end - start) + " ns");
    }
}




// output

// BUBBLE SORT

// Pass 1
// Order ID: 101 Amount: 2500.0
// Order ID: 103 Amount: 3500.0
// Order ID: 104 Amount: 2500.0
// Order ID: 102 Amount: 1500.0
// Order ID: 106 Amount: 4500.0
// Order ID: 107 Amount: 2000.0
// Order ID: 108 Amount: 3000.0
// Order ID: 105 Amount: 500.0

// Pass 2
// Order ID: 103 Amount: 3500.0
// Order ID: 101 Amount: 2500.0
// Order ID: 104 Amount: 2500.0
// Order ID: 106 Amount: 4500.0
// Order ID: 107 Amount: 2000.0
// Order ID: 108 Amount: 3000.0
// Order ID: 102 Amount: 1500.0
// Order ID: 105 Amount: 500.0

// Pass 3
// Order ID: 103 Amount: 3500.0
// Order ID: 101 Amount: 2500.0
// Order ID: 106 Amount: 4500.0
// Order ID: 104 Amount: 2500.0
// Order ID: 108 Amount: 3000.0
// Order ID: 107 Amount: 2000.0
// Order ID: 102 Amount: 1500.0
// Order ID: 105 Amount: 500.0

// Bubble Sort Time: 55360500 ns

// MERGE SORT
// Order ID: 106 Amount: 4500.0
// Order ID: 103 Amount: 3500.0
// Order ID: 108 Amount: 3000.0
// Order ID: 101 Amount: 2500.0
// Order ID: 104 Amount: 2500.0
// Order ID: 107 Amount: 2000.0
// Order ID: 102 Amount: 1500.0
// Order ID: 105 Amount: 500.0

// Merge Sort Time: 253201 ns

// BUILT-IN SORT
// Order ID: 106 Amount: 4500.0
// Order ID: 103 Amount: 3500.0
// Order ID: 108 Amount: 3000.0
// Order ID: 101 Amount: 2500.0
// Order ID: 104 Amount: 2500.0
// Order ID: 107 Amount: 2000.0
// Order ID: 102 Amount: 1500.0
// Order ID: 105 Amount: 500.0

// Built-in Sort Time: 13627101 ns
