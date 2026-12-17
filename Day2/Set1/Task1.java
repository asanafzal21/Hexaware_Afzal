
package com.example;

public class Task1 {

    static class Node {
        String data;
        Node left, right;

        Node(String data) {
            this.data = data;
        }
    }

    static Node root = null;

    static void insert(String data) {
        root = insertNode(root, data);
    }

    static Node insertNode(Node root, String data) {
        if (root == null) {
            return new Node(data);
        }

        if (data.compareToIgnoreCase(root.data) < 0) {
            root.left = insertNode(root.left, data);
        } else if (data.compareToIgnoreCase(root.data) > 0) {
            root.right = insertNode(root.right, data);
        }

        return root;
    }

    static boolean search(Node root, String key) {
        if (root == null) {
            return false;
        }

        if (root.data.equalsIgnoreCase(key)) {
            return true;
        }

        if (key.compareToIgnoreCase(root.data) < 0) {
            return search(root.left, key);
        }

        return search(root.right, key);
    }

    static void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.data + " ");
            inorder(root.right);
        }
    }

    static void preorder(Node root) {
        if (root != null) {
            System.out.print(root.data + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    static void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.data + " ");
        }
    }

    public static void main(String[] args) {

        String[] categories = {
            "Electronics", "Clothing", "Books", "Furniture",
            "Beauty", "Sports", "Toys", "Groceries",
            "Footwear", "Mobiles", "Laptops", "Watches",
            "Jewellery", "Kitchen", "Gaming"
        };

        for (String category : categories) {
            insert(category);
        }

        System.out.println("INORDER:");
        inorder(root);

        System.out.println("\n\nPREORDER:");
        preorder(root);

        System.out.println("\n\nPOSTORDER:");
        postorder(root);

        System.out.println("\n\nSearch Books: " +
                search(root, "Books"));

        System.out.println("Search Vehicles: " +
                search(root, "Vehicles"));
    }
}



// output



//   INORDER:
// Beauty Books Clothing Electronics Footwear Furniture Gaming Groceries Jewellery Kitchen Laptops Mobiles Sports Toys Watches

// PREORDER:
// Electronics Clothing Books Beauty Furniture Footwear Gaming Sports Groceries Toys Jewellery Kitchen Mobiles Laptops Watches

// POSTORDER:
// Beauty Books Footwear Gaming Furniture Clothing Kitchen Jewellery Groceries Toys Sports Laptops Watches Mobiles Electronics

// Search Books: true
// Search Vehicles: false
