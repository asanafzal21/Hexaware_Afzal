
package com.example;

import java.time.LocalDateTime;

public class Task2 {

    static class Transaction {
        int id;
        LocalDateTime date;

        Transaction(int id, String date) {
            this.id = id;
            this.date = LocalDateTime.parse(date);
        }

        public String toString() {
            return id + " - " + date;
        }
    }

    static void display(Transaction[] arr) {
        for (Transaction t : arr) {
            System.out.println(t);
        }
    }

    static void insertionSort(Transaction[] arr) {

        for (int i = 1; i < arr.length; i++) {

            Transaction key = arr[i];
            int j = i - 1;

            while (j >= 0 && arr[j].date.isAfter(key.date)) {
                arr[j + 1] = arr[j];
                j--;
            }

            arr[j + 1] = key;
        }
    }

    static void mergeSort(Transaction[] arr, int left, int right) {

        if (left < right) {

            int mid = (left + right) / 2;

            mergeSort(arr, left, mid);
            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }

    static void merge(Transaction[] arr, int left, int mid, int right) {

        Transaction[] temp = new Transaction[right - left + 1];

        int i = left;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= right) {

            if (!arr[i].date.isAfter(arr[j].date)) {
                temp[k++] = arr[i++];
            } else {
                temp[k++] = arr[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = arr[i++];
        }

        while (j <= right) {
            temp[k++] = arr[j++];
        }

        for (i = 0; i < temp.length; i++) {
            arr[left + i] = temp[i];
        }
    }

    public static void main(String[] args) {

        Transaction[] a = {
            new Transaction(101, "2026-12-16T10:30:00"),
            new Transaction(102, "2026-12-16T09:15:00"),
            new Transaction(103, "2026-12-16T10:30:00"),
            new Transaction(104, "2026-12-16T08:45:00")
        };

        Transaction[] b = a.clone();

        System.out.println("Insertion Sort:");
        insertionSort(a);
        display(a);

        System.out.println("\nMerge Sort:");
        mergeSort(b, 0, b.length - 1);
        display(b);
    }
}




// Output


//   Insertion Sort:
// 104 - 2026-12-16T08:45
// 102 - 2026-12-16T09:15
// 101 - 2026-12-16T10:30
// 103 - 2026-12-16T10:30

// Merge Sort:
// 104 - 2026-12-16T08:45
// 102 - 2026-12-16T09:15
// 101 - 2026-12-16T10:30
// 103 - 2026-12-16T10:30
