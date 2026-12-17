
package com.example;

import java.util.HashMap;

public class Task2 {

    static class Node {
        String key;
        int value;
        Node next;

        Node(String key, int value) {
            this.key = key;
            this.value = value;
        }
    }

    static class MyHashTable {
        Node[] table;

        MyHashTable(int size) {
            table = new Node[size];
        }

        int hash(String key) {
            int number = Integer.parseInt(key.substring(4));
            return number % table.length;
        }

        void put(String key, int value) {
            int index = hash(key);

            Node newNode = new Node(key, value);
            newNode.next = table[index];
            table[index] = newNode;
        }

        int get(String key) {
            int index = hash(key);
            Node temp = table[index];

            while (temp != null) {
                if (temp.key.equals(key)) {
                    return temp.value;
                }
                temp = temp.next;
            }

            return -1;
        }
    }

    public static void main(String[] args) {

        MyHashTable myTable = new MyHashTable(10);

        myTable.put("SKU-1", 100);
        myTable.put("SKU-11", 200);

        System.out.println("Custom Hash Table");
        System.out.println("SKU-1: " + myTable.get("SKU-1"));
        System.out.println("SKU-11: " + myTable.get("SKU-11"));
        System.out.println("Both keys have bucket: " +
                myTable.hash("SKU-1"));

        int n = 100000;

        MyHashTable custom = new MyHashTable(1009);
        HashMap<String, Integer> map = new HashMap<>();

        for (int i = 0; i < n; i++) {
            String sku = "SKU-" + i;
            custom.put(sku, i);
            map.put(sku, i);
        }

        long start = System.nanoTime();

        for (int i = 0; i < n; i++) {
            custom.get("SKU-" + i);
        }

        long end = System.nanoTime();
        long customTime = end - start;

        start = System.nanoTime();

        for (int i = 0; i < n; i++) {
            map.get("SKU-" + i);
        }

        end = System.nanoTime();
        long mapTime = end - start;

        System.out.println("\n100000 SKU LOOKUP");
        System.out.println("Custom Hash Table: " +
                customTime + " ns");

        System.out.println("HashMap: " +
                mapTime + " ns");
    }
}


// output 



//   Custom Hash Table
// SKU-1: 100
// SKU-11: 200
// Both keys have bucket: 1

// 100000 SKU LOOKUP
// Custom Hash Table: 117752488 ns
// HashMap: 24648929 ns
