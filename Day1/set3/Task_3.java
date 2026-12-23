
import java.util.*;

public class Task_3 {

    static void addBooking(HashSet<String> bookings,
                           int patientID, String slot) {

        String key = patientID + "-" + slot;

        if (bookings.contains(key)) {
            System.out.println("Double Booking Detected: " + key);
        } else {
            bookings.add(key);
            System.out.println("Booking Successful: " + key);
        }
    }

    public static void main(String args[]) {

        HashSet<String> bookings = new HashSet<>();

        addBooking(bookings, 101, "10AM");
        addBooking(bookings, 102, "10AM");
        addBooking(bookings, 103, "11AM");

        addBooking(bookings, 101, "10AM");
        addBooking(bookings, 101, "11AM");

        System.out.println("\nAll Bookings:");

        for (String s : bookings)
            System.out.println(s);
    }
}



// output


//   Booking Successful: 101-10AM
// Booking Successful: 102-10AM
// Booking Successful: 103-11AM
// Double Booking Detected: 101-10AM
// Booking Successful: 101-11AM

// All Bookings:
// 101-10AM
// 102-10AM
// 103-11AM
// 101-11AM
