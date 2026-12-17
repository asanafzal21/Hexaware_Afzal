
package com.example;

public class Task5 {

    public static void main(String[] args) {

        int[] orders = {100, 200, 300, 400, 500, 600, 700};

        int target = 800;

        int left = 0;
        int right = orders.length - 1;

        System.out.println("Pairs with sum " + target + ":");

        while (left < right) {

            int sum = orders[left] + orders[right];

            if (sum == target) {

                System.out.println(
                    orders[left] + " + " + orders[right]
                );

                left++;
                right--;

            } else if (sum < target) {

                left++;

            } else {

                right--;
            }
        }
    }
}




// output


//   Pairs with sum 800:
// 100 + 700
// 200 + 600
// 300 + 500
