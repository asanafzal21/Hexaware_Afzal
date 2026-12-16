
package com.example;

import java.util.*;

public class Task3 {

    static class Transaction {
        int id;
        String account;
        double amount;
        String merchant;
        long time;

        Transaction(int id, String account, double amount,
                    String merchant, long time) {
            this.id = id;
            this.account = account;
            this.amount = amount;
            this.merchant = merchant;
            this.time = time;
        }
    }

    static void findDuplicates(Transaction[] arr) {

        HashMap<String, ArrayList<Transaction>> map = new HashMap<>();

        for (Transaction t : arr) {

            String key = t.account + "-" + t.amount + "-" + t.merchant;

            if (!map.containsKey(key)) {
                map.put(key, new ArrayList<>());
            }

            ArrayList<Transaction> list = map.get(key);

            for (Transaction old : list) {

                if (Math.abs(t.time - old.time) <= 60) {
                    System.out.println(
                        "Duplicate: Transaction " + old.id +
                        " and " + t.id
                    );
                }
            }

            list.add(t);
        }
    }

    public static void main(String[] args) {

        Transaction[] arr = {
            new Transaction(101, "A101", 500, "Amazon", 1000),
            new Transaction(102, "A102", 300, "Flipkart", 1100),
            new Transaction(103, "A101", 500, "Amazon", 1040),
            new Transaction(104, "A101", 500, "Amazon", 1200),
            new Transaction(105, "A102", 300, "Flipkart", 1120)
        };

        findDuplicates(arr);
    }
}



// Output


//   Duplicate: Transaction 101 and 103
// Duplicate: Transaction 102 and 105
