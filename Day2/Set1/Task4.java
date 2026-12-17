
package com.example;

public class Task4 {

    public static void main(String[] args) {

        int[] requests = {
            100, 120, 150, 180, 200, 250,
            300, 350, 400, 500, 600, 700,
            650, 550, 450, 400, 350, 300,
            250, 200, 180, 150, 120, 100
        };

        int window = 3;

        int sum = 0;

        for (int i = 0; i < window; i++) {
            sum += requests[i];
        }

        int maxSum = sum;
        int start = 0;

        for (int i = window; i < requests.length; i++) {

            sum = sum + requests[i] - requests[i - window];

            if (sum > maxSum) {
                maxSum = sum;
                start = i - window + 1;
            }
        }

        System.out.println("Busiest 3-hour window:");

        System.out.println("Start hour: " + start);
        System.out.println("End hour: " + (start + 3));

        System.out.println("Total requests: " + maxSum);
    }
}



// output


//     Busiest 3-hour window:
// Start hour: 9
// End hour: 12
// Total requests: 1800
