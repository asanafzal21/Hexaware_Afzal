
package com.example;

import java.util.*;

public class Task4 {

    static class Order {
        int orderId;
        double amount;

        Order(int orderId, double amount) {
            this.orderId = orderId;
            this.amount = amount;
        }

        public String toString() {
            return "Order ID: " + orderId + ", Amount: " + amount;
        }
    }

    // OWN STACK

    static class MyStack {

        Order[] stack = new Order[100];
        int top = -1;

        void push(Order o) {
            if (top == stack.length - 1) {
                System.out.println("Stack is full");
                return;
            }

            stack[++top] = o;
        }

        Order pop() {
            if (top == -1) {
                System.out.println("Stack is empty");
                return null;
            }

            return stack[top--];
        }

        boolean isEmpty() {
            return top == -1;
        }
    }

    // OWN QUEUE

    static class MyQueue {

        Order[] queue = new Order[100];
        int front = 0;
        int rear = -1;
        int size = 0;

        void add(Order o) {
            if (size == queue.length) {
                System.out.println("Queue is full");
                return;
            }

            rear = (rear + 1) % queue.length;
            queue[rear] = o;
            size++;
        }

        Order remove() {
            if (size == 0) {
                System.out.println("Queue is empty");
                return null;
            }

            Order o = queue[front];
            front = (front + 1) % queue.length;
            size--;

            return o;
        }

        boolean isEmpty() {
            return size == 0;
        }
    }

    public static void main(String[] args) {

        Order o1 = new Order(101, 2500);
        Order o2 = new Order(102, 1500);
        Order o3 = new Order(103, 3500);

        // STACK FOR UNDO

        System.out.println("OWN STACK - UNDO ORDER EDIT");

        MyStack myStack = new MyStack();

        myStack.push(o1);
        myStack.push(o2);
        myStack.push(o3);

        Order undo = myStack.pop();

        System.out.println("Last edited order undone:");
        System.out.println(undo);

        // BUILT-IN STACK

        System.out.println("\nBUILT-IN STACK");

        Stack<Order> builtInStack = new Stack<>();

        builtInStack.push(o1);
        builtInStack.push(o2);
        builtInStack.push(o3);

        System.out.println("Undo: " + builtInStack.pop());

        // QUEUE FOR DISPATCH

        System.out.println("\nOWN QUEUE - ORDER DISPATCH");

        MyQueue myQueue = new MyQueue();

        myQueue.add(o1);
        myQueue.add(o2);
        myQueue.add(o3);

        while (!myQueue.isEmpty()) {
            System.out.println("Dispatched: " + myQueue.remove());
        }

        // BUILT-IN QUEUE

        System.out.println("\nBUILT-IN QUEUE");

        Queue<Order> builtInQueue = new ArrayDeque<>();

        builtInQueue.add(o1);
        builtInQueue.add(o2);
        builtInQueue.add(o3);

        while (!builtInQueue.isEmpty()) {
            System.out.println("Dispatched: " + builtInQueue.remove());
        }
    }
}  



//Output


// OWN STACK - UNDO ORDER EDIT
// Last edited order undone:
// Order ID: 103, Amount: 3500.0

// BUILT-IN STACK
// Undo: Order ID: 103, Amount: 3500.0

// OWN QUEUE - ORDER DISPATCH
// Dispatched: Order ID: 101, Amount: 2500.0
// Dispatched: Order ID: 102, Amount: 1500.0
// Dispatched: Order ID: 103, Amount: 3500.0

// BUILT-IN QUEUE
// Dispatched: Order ID: 101, Amount: 2500.0
// Dispatched: Order ID: 102, Amount: 1500.0
// Dispatched: Order ID: 103, Amount: 3500.0









