
package com.example;

import java.util.*;

public class Task3 {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    static void addService(String service) {
        graph.putIfAbsent(service, new ArrayList<>());
    }

    static void addDependency(String from, String to) {
        graph.get(from).add(to);
    }

    static void bfs() {

        Map<String, Integer> indegree = new HashMap<>();

        for (String service : graph.keySet()) {
            indegree.put(service, 0);
        }

        for (String service : graph.keySet()) {
            for (String next : graph.get(service)) {
                indegree.put(next, indegree.get(next) + 1);
            }
        }

        Queue<String> queue = new LinkedList<>();

        for (String service : graph.keySet()) {
            if (indegree.get(service) == 0) {
                queue.add(service);
            }
        }

        int count = 0;

        System.out.println("BFS Deployment Order:");

        while (!queue.isEmpty()) {
            String current = queue.poll();
            System.out.print(current + " ");
            count++;

            for (String next : graph.get(current)) {
                indegree.put(next, indegree.get(next) - 1);

                if (indegree.get(next) == 0) {
                    queue.add(next);
                }
            }
        }

        if (count != graph.size()) {
            System.out.println("\nCircular dependency detected!");
        } else {
            System.out.println();
        }
    }

    static void dfsUtil(String service, Set<String> visited,
                        Stack<String> stack) {

        visited.add(service);

        for (String next : graph.get(service)) {
            if (!visited.contains(next)) {
                dfsUtil(next, visited, stack);
            }
        }

        stack.push(service);
    }

    static void dfs() {

        Set<String> visited = new HashSet<>();
        Stack<String> stack = new Stack<>();

        for (String service : graph.keySet()) {
            if (!visited.contains(service)) {
                dfsUtil(service, visited, stack);
            }
        }

        System.out.println("DFS Deployment Order:");

        while (!stack.isEmpty()) {
            System.out.print(stack.pop() + " ");
        }

        System.out.println();
    }

    public static void main(String[] args) {

        addService("Cart");
        addService("Pricing");
        addService("Inventory");
        addService("Payment");
        addService("Shipping");

        addDependency("Cart", "Pricing");
        addDependency("Pricing", "Inventory");
        addDependency("Inventory", "Payment");
        addDependency("Payment", "Shipping");

        bfs();
        dfs();

        System.out.println("\nAdding circular dependency...");
        addDependency("Shipping", "Cart");

        bfs();
    }
}


// output

//   BFS Deployment Order:
// Cart Pricing Inventory Payment Shipping

// DFS Deployment Order:
// Cart Pricing Inventory Payment Shipping

// Adding circular dependency...
// BFS Deployment Order:
// Circular dependency detected!
