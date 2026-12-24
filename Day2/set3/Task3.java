
package com.example;

import java.util.*;

public class Task3 {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    static void addEdge(String source, String destination) {
        graph.get(source).add(destination);
        graph.get(destination).add(source);
    }

    // BFS - shortest path in an unweighted graph
    static void bfs(String start, String end) {

        Queue<String> queue = new LinkedList<>();
        Set<String> visited = new HashSet<>();

        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {
                break;
            }

            for (String neighbour : graph.get(current)) {

                if (!visited.contains(neighbour)) {

                    visited.add(neighbour);
                    parent.put(neighbour, current);
                    queue.add(neighbour);
                }
            }
        }

        if (!visited.contains(end)) {
            System.out.println("No route found");
            return;
        }

        List<String> path = new ArrayList<>();

        for (String node = end;
             node != null;
             node = parent.get(node)) {

            path.add(node);
        }

        Collections.reverse(path);

        System.out.println("Shortest route: " + path);
        System.out.println("Total hops: " + (path.size() - 1));
    }

    // DFS - find all reachable hubs
    static void dfs(String current, Set<String> visited) {

        visited.add(current);
        System.out.print(current + " ");

        for (String neighbour : graph.get(current)) {

            if (!visited.contains(neighbour)) {
                dfs(neighbour, visited);
            }
        }
    }

    public static void main(String[] args) {

        String[] hubs = {
            "A", "B", "C", "D", "E",
            "F", "G", "H", "I", "J"
        };

        for (String hub : hubs) {
            graph.put(hub, new ArrayList<>());
        }

        // Direct routes between hubs
        addEdge("A", "B");
        addEdge("A", "C");
        addEdge("B", "D");
        addEdge("B", "E");
        addEdge("C", "F");
        addEdge("D", "G");
        addEdge("E", "G");
        addEdge("F", "H");
        addEdge("G", "I");
        addEdge("H", "I");
        addEdge("I", "J");

        System.out.println("Adjacency List:");

        for (String hub : graph.keySet()) {
            System.out.println(hub + " -> " + graph.get(hub));
        }

        System.out.println("\nBFS from A to J:");
        bfs("A", "J");

        System.out.println("\nDFS from central depot A:");
        Set<String> visited = new LinkedHashSet<>();
        dfs("A", visited);
    }
}



// output


//   Adjacency List:
// A -> [B, C]
// B -> [A, D, E]
// C -> [A, F]
// D -> [B, G]
// E -> [B, G]
// F -> [C, H]
// G -> [D, E, I]
// H -> [F, I]
// I -> [G, H, J]
// J -> [I]

// BFS from A to J:
// Shortest route: [A, B, D, G, I, J]
// Total hops: 5

// DFS from central depot A:
// A B D G E I H F C J
