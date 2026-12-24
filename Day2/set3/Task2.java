
package com.example;

import java.util.*;

public class Task2 {

    public static void main(String[] args) {

        // Store tracking number and parcel details
        HashMap<String, String> parcels = new HashMap<>();

        parcels.put("TRK1001", "Laptop");
        parcels.put("TRK1002", "Mobile");
        parcels.put("TRK1003", "Documents");

        // Store scanned hubs for each parcel
        HashMap<String, List<String>> scans = new HashMap<>();

        scans.put("TRK1001",
                Arrays.asList("HUB-A", "HUB-B", "HUB-A"));

        scans.put("TRK1002",
                Arrays.asList("HUB-C", "HUB-D"));

        scans.put("TRK1003",
                Arrays.asList("HUB-B", "HUB-B"));

        // Search parcel
        String trackingNumber = "TRK1001";

        if (parcels.containsKey(trackingNumber)) {
            System.out.println("Parcel found: "
                    + parcels.get(trackingNumber));
        } else {
            System.out.println("Parcel not found");
        }

        // Check duplicate scans at the same hub
        System.out.println("\nDuplicate scans:");

        for (String tracking : scans.keySet()) {

            HashSet<String> visited = new HashSet<>();

            for (String hub : scans.get(tracking)) {

                if (!visited.add(hub)) {
                    System.out.println(
                            tracking + " scanned twice at " + hub);
                }
            }
        }
    }
}



// output

//   Parcel found: Laptop

// Duplicate scans:
// TRK1001 scanned twice at HUB-A
// TRK1003 scanned twice at HUB-B
