
import java.util.*;

public class Task_5 {

    static class Appointment {
        int start, end;

        Appointment(int s, int e) {
            start = s;
            end = e;
        }
    }

    static int findPrevious(Appointment arr[], int index) {
        for (int j = index - 1; j >= 0; j--) {
            if (arr[j].end <= arr[index].start)
                return j;
        }
        return -1;
    }

    static int dpSolution(Appointment arr[]) {

        int n = arr.length;

        Arrays.sort(arr, (a, b) -> a.end - b.end);

        int dp[] = new int[n];
        dp[0] = 1;

        for (int i = 1; i < n; i++) {

            int skip = dp[i - 1];
            int take = 1;

            int previous = findPrevious(arr, i);

            if (previous != -1)
                take = 1 + dp[previous];

            dp[i] = Math.max(skip, take);
        }

        System.out.println("DP Array: " + Arrays.toString(dp));

        return dp[n - 1];
    }

    static int greedySolution(Appointment arr[]) {

        Arrays.sort(arr, (a, b) -> a.end - b.end);

        int count = 0;
        int lastEnd = -1;

        for (Appointment a : arr) {
            if (a.start >= lastEnd) {
                count++;
                lastEnd = a.end;
            }
        }

        return count;
    }

    public static void main(String args[]) {

        Appointment arr[] = {
            new Appointment(9, 10),
            new Appointment(9, 12),
            new Appointment(10, 11),
            new Appointment(11, 12),
            new Appointment(12, 14),
            new Appointment(10, 13),
            new Appointment(14, 15)
        };

        Appointment a[] = arr.clone();
        Appointment b[] = arr.clone();

        System.out.println("Dynamic Programming");

        System.out.println("Maximum Appointments: "
                + dpSolution(a));

        System.out.println("\nGreedy Approach");

        System.out.println("Maximum Appointments: "
                + greedySolution(b));
    }
}



// output


//   Dynamic Programming
// DP Array: [1, 1, 2, 3, 4, 4, 5]
// Maximum Appointments: 5

// Greedy Approach
// Maximum Appointments: 5
