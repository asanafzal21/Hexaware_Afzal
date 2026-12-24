
package com.example;

public class Task5 {

    static boolean isPalindrome(String route) {

        // Convert to uppercase
        route = route.toUpperCase();

        // Remove spaces and separators
        route = route.replaceAll("[^A-Z0-9]", "");

        int left = 0;
        int right = route.length() - 1;

        // Two pointer approach
        while (left < right) {

            if (route.charAt(left) != route.charAt(right)) {
                return false;
            }

            left++;
            right--;
        }

        return true;
    }

    public static void main(String[] args) {

        String route1 = "A-B-C-B-A";
        String route2 = "A-B-C-D";

        System.out.println("Route 1: " + route1);

        if (isPalindrome(route1)) {
            System.out.println("Palindrome route");
        } else {
            System.out.println("Not a palindrome route");
        }

        System.out.println();

        System.out.println("Route 2: " + route2);

        if (isPalindrome(route2)) {
            System.out.println("Palindrome route");
        } else {
            System.out.println("Not a palindrome route");
        }
    }
}


// output


//   Route 1: A-B-C-B-A
// Palindrome route

// Route 2: A-B-C-D
// Not a palindrome route
