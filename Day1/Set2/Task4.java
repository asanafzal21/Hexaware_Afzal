
package com.example;

public class Task4 {

    static class MyQueue {
        int[] arr = new int[10];
        int front = 0;
        int rear = -1;

        void add(int value) {
            if (rear == arr.length - 1) {
                System.out.println("Queue is full");
                return;
            }

            arr[++rear] = value;
        }

        int remove() {
            if (front > rear) {
                return -1;
            }

            return arr[front++];
        }

        boolean isEmpty() {
            return front > rear;
        }
    }

    static class MyStack {
        int[] arr = new int[10];
        int top = -1;

        void push(int value) {
            if (top == arr.length - 1) {
                System.out.println("Stack is full");
                return;
            }

            arr[++top] = value;
        }

        int pop() {
            if (top == -1) {
                return -1;
            }

            return arr[top--];
        }

        boolean isEmpty() {
            return top == -1;
        }
    }

    public static void main(String[] args) {

        MyQueue queue = new MyQueue();

        System.out.println("Manual Review Queue:");

        queue.add(101);
        queue.add(102);
        queue.add(103);

        while (!queue.isEmpty()) {
            System.out.println("Reviewing: " + queue.remove());
        }

        MyStack stack = new MyStack();

        System.out.println("\nReverse Last Adjustment:");

        stack.push(500);
        stack.push(1000);
        stack.push(1500);

        System.out.println("Reversed Adjustment: " + stack.pop());
        System.out.println("Reversed Adjustment: " + stack.pop());
        System.out.println("Reversed Adjustment: " + stack.pop());
    }
}



// Output

//   Manual Review Queue:
// Reviewing: 101
// Reviewing: 102
// Reviewing: 103

// Reverse Last Adjustment:
// Reversed Adjustment: 1500
// Reversed Adjustment: 1000
// Reversed Adjustment: 500
