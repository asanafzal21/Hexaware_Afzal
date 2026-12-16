
package com.example;

import java.util.*;

public class Task5 {

    static void greedy(int amount, int[] coins) {

        int count = 0;

        System.out.println("Greedy Method:");

        for (int coin : coins) {

            int number = amount / coin;

            if (number > 0) {
                System.out.println(coin + " x " + number);
                count += number;
                amount = amount % coin;
            }
        }

        if (amount == 0) {
            System.out.println("Minimum coins: " + count);
        } else {
            System.out.println("Exact amount cannot be returned");
        }
    }

    static void dp(int amount, int[] coins) {

        int[] dp = new int[amount + 1];

        Arrays.fill(dp, amount + 1);

        dp[0] = 0;

        for (int i = 1; i <= amount; i++) {

            for (int coin : coins) {

                if (coin <= i) {
                    dp[i] = Math.min(dp[i],
                            dp[i - coin] + 1);
                }
            }
        }

        System.out.println("Dynamic Programming:");

        if (dp[amount] > amount) {
            System.out.println("Exact amount cannot be returned");
        } else {
            System.out.println("Minimum coins: " + dp[amount]);
        }
    }

    public static void main(String[] args) {

        int amount = 6;

        int[] coins = {4, 3, 1};

        greedy(amount, coins);

        dp(amount, coins);
    }
}




//Output

// Greedy Method:
// 4 x 1
// 1 x 2
// Minimum coins: 3

// Dynamic Programming:
// Minimum coins: 2
