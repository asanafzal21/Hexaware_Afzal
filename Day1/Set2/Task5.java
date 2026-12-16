
package com.example;

public class Task5 {

    static class Result {
        int min;
        int max;

        Result(int min, int max) {
            this.min = min;
            this.max = max;
        }
    }

    static void bruteForce(int[] arr) {

        int min = arr[0];
        int max = arr[0];

        for (int i = 1; i < arr.length; i++) {

            if (arr[i] < min) {
                min = arr[i];
            }

            if (arr[i] > max) {
                max = arr[i];
            }
        }

        System.out.println("Brute Force:");
        System.out.println("Minimum Amount: " + min);
        System.out.println("Maximum Amount: " + max);
    }

    static Result divideAndConquer(int[] arr, int low, int high) {

        if (low == high) {
            return new Result(arr[low], arr[low]);
        }

        if (high == low + 1) {

            int min = Math.min(arr[low], arr[high]);
            int max = Math.max(arr[low], arr[high]);

            return new Result(min, max);
        }

        int mid = (low + high) / 2;

        Result left = divideAndConquer(arr, low, mid);
        Result right = divideAndConquer(arr, mid + 1, high);

        int min = Math.min(left.min, right.min);
        int max = Math.max(left.max, right.max);

        return new Result(min, max);
    }

    public static void main(String[] args) {

        int[] arr = {500, 1200, 300, 2500, 800, 4000, 150};

        bruteForce(arr);

        Result result = divideAndConquer(arr, 0, arr.length - 1);

        System.out.println("\nDivide and Conquer:");
        System.out.println("Minimum Amount: " + result.min);
        System.out.println("Maximum Amount: " + result.max);
    }
}




// Output

//   Brute Force:
// Minimum Amount: 150
// Maximum Amount: 4000

// Divide and Conquer:
// Minimum Amount: 150
// Maximum Amount: 4000
