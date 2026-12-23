
public class Task_4 {

    static class MyQueue {
        int arr[] = new int[10];
        int front = 0, rear = -1, size = 0;

        void enqueue(int token) {
            if (size == arr.length) {
                System.out.println("Queue Full");
                return;
            }

            rear = (rear + 1) % arr.length;
            arr[rear] = token;
            size++;

            System.out.println("Added Token: " + token);
        }

        void dequeue() {
            if (size == 0) {
                System.out.println("Queue Empty");
                return;
            }

            System.out.println("Serving Token: " + arr[front]);
            front = (front + 1) % arr.length;
            size--;
        }

        void display() {
            System.out.print("Queue: ");

            for (int i = 0; i < size; i++)
                System.out.print(arr[(front + i) % arr.length] + " ");

            System.out.println();
        }
    }

    static class MyStack {
        int arr[] = new int[10];
        int top = -1;

        void push(int id) {
            if (top == arr.length - 1) {
                System.out.println("Stack Full");
                return;
            }

            arr[++top] = id;
            System.out.println("Viewed Patient: " + id);
        }

        void pop() {
            if (top == -1) {
                System.out.println("Stack Empty");
                return;
            }

            System.out.println("Recently Viewed: " + arr[top--]);
        }

        void display() {
            System.out.print("Recent Patients: ");

            for (int i = top; i >= 0; i--)
                System.out.print(arr[i] + " ");

            System.out.println();
        }
    }

    public static void main(String args[]) {

        System.out.println("QUEUE");

        MyQueue q = new MyQueue();

        q.enqueue(101);
        q.enqueue(102);
        q.enqueue(103);

        q.display();
        q.dequeue();
        q.display();

        System.out.println("\nSTACK");

        MyStack s = new MyStack();

        s.push(201);
        s.push(202);
        s.push(203);

        s.display();
        s.pop();
        s.display();
    }
}



output


//   QUEUE
// Added Token: 101
// Added Token: 102
// Added Token: 103
// Queue: 101 102 103
// Serving Token: 101
// Queue: 102 103

// STACK
// Viewed Patient: 201
// Viewed Patient: 202
// Viewed Patient: 203
// Recent Patients: 203 202 201
// Recently Viewed: 203
// Recent Patients: 202 201
