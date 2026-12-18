
import java.util.*;

public class Task3 {

    static Map<String, List<String>> graph = new HashMap<>();

    static void addEdge(String from, String to) {
        graph.putIfAbsent(from, new ArrayList<>());
        graph.putIfAbsent(to, new ArrayList<>());
        graph.get(from).add(to);
    }

    static void bfs(String start, String end) {

        if (!graph.containsKey(start) || !graph.containsKey(end)) {
            System.out.println("No path found");
            return;
        }

        Queue<String> queue = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {

                List<String> path = new ArrayList<>();

                while (current != null) {
                    path.add(current);
                    current = parent.get(current);
                }

                Collections.reverse(path);
                System.out.println("Shortest Path: " + path);
                return;
            }

            for (String next : graph.get(current)) {
                if (!parent.containsKey(next)) {
                    parent.put(next, current);
                    queue.add(next);
                }
            }
        }

        System.out.println("No path found");
    }

    static boolean dfs(String node, Set<String> visited, Set<String> path) {

        visited.add(node);
        path.add(node);

        for (String next : graph.get(node)) {

            if (!visited.contains(next)) {
                if (dfs(next, visited, path))
                    return true;
            } else if (path.contains(next)) {
                return true;
            }
        }

        path.remove(node);
        return false;
    }

    static void detectCycle() {

        Set<String> visited = new HashSet<>();
        Set<String> path = new HashSet<>();

        for (String node : graph.keySet()) {
            if (!visited.contains(node)) {
                if (dfs(node, visited, path)) {
                    System.out.println("Cycle Detected");
                    return;
                }
            }
        }

        System.out.println("No Cycle Found");
    }

    public static void main(String[] args) {

        addEdge("Registration", "Assessment");
        addEdge("Assessment", "Surveyor");
        addEdge("Surveyor", "Settlement");
        addEdge("Assessment", "Settlement");

        bfs("Registration", "Settlement");
        detectCycle();
    }
}



// output

//   Shortest Path: [Registration, Assessment, Settlement]
// No Cycle Found
