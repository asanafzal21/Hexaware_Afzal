
package com.example;

public class Task1 {

    static int linearSearch(int[] arr, int key) {

        int count = 0;

        for (int i = 0; i < arr.length; i++) {
            count++;

            if (arr[i] == key) {
                System.out.println("Linear Search Comparisons: " + count);
                return i;
            }
        }

        System.out.println("Linear Search Comparisons: " + count);
        return -1;
    }

    static int binarySearch(int[] arr, int key) {

        int low = 0;
        int high = arr.length - 1;
        int count = 0;

        while (low <= high) {

            int mid = (low + high) / 2;
            count++;

            if (arr[mid] == key) {
                System.out.println("Binary Search Comparisons: " + count);
                return mid;
            }

            if (arr[mid] < key) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        System.out.println("Binary Search Comparisons: " + count);
        return -1;
    }

    public static void main(String[] args) {

        int[] transactions = new int[100000];

        for (int i = 0; i < transactions.length; i++) {
            transactions[i] = i + 1;
        }

        int key = 50000;

        System.out.println("Transaction ID: " + key);

        int linearResult = linearSearch(transactions, key);
        System.out.println("Linear Search Index: " + linearResult);

        int binaryResult = binarySearch(transactions, key);
        System.out.println("Binary Search Index: " + binaryResult);
    }
}



// Output



//   Transaction ID: 50000
// Linear Search Comparisons: 50000
// Linear Search Index: 49999
// Binary Search Comparisons: 1
// Binary Search Index: 49999
