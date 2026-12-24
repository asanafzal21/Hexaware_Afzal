
package com.example;

public class Task4 {

    public static void main(String[] args) {

        int[] parcels = {12, 15, 10, 20, 25, 18, 30, 22};

        int k = 4;

        // Calculate the first window sum
        int windowSum = 0;

        for (int i = 0; i < k; i++) {
            windowSum += parcels[i];
        }

        int maxSum = windowSum;
        int startIndex = 0;

        // Sliding window
        for (int i = k; i < parcels.length; i++) {

            windowSum = windowSum + parcels[i]
                        - parcels[i - k];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                startIndex = i - k + 1;
            }
        }

        double average = (double) maxSum / k;

        System.out.println("Maximum 4-hour parcel count: " + maxSum);

        System.out.println("Starting hour: " + (startIndex + 1));

        System.out.println("Ending hour: " + (startIndex + k));

        System.out.println("Highest average: " + average);
    }
}



// output

//   Maximum 4-hour parcel count: 95
// Starting hour: 5
// Ending hour: 8
// Highest average: 23.75
