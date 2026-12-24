
package com.example;

class Node {
    int hubCode;
    Node left, right;

    Node(int hubCode) {
        this.hubCode = hubCode;
    }
}

public class Task1 {

    static Node insert(Node root, int code) {
        if (root == null) {
            return new Node(code);
        }

        if (code < root.hubCode) {
            root.left = insert(root.left, code);
        } else if (code > root.hubCode) {
            root.right = insert(root.right, code);
        }

        return root;
    }

    static boolean search(Node root, int code) {
        if (root == null) {
            return false;
        }

        if (root.hubCode == code) {
            return true;
        }

        if (code < root.hubCode) {
            return search(root.left, code);
        }

        return search(root.right, code);
    }

    // Height is measured in number of levels.
    static int height(Node root) {
        if (root == null) {
            return 0;
        }

        return 1 + Math.max(height(root.left), height(root.right));
    }

    public static void main(String[] args) {

        Node root = null;

        int[] hubs = {50, 30, 70, 20, 40, 60, 80};

        for (int code : hubs) {
            root = insert(root, code);
        }

        System.out.println("Hub codes inserted successfully");

        int key = 40;

        if (search(root, key)) {
            System.out.println("Hub " + key + " found");
        } else {
            System.out.println("Hub " + key + " not found");
        }

        System.out.println("Height of BST: " + height(root));
    }
}




// output


//   Hub codes inserted successfully
// Hub 40 found
// Height of BST: 3
