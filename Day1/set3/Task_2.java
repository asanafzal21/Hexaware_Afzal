
public class Task_2 {

    static int swaps = 0;

    static class Appointment {
        int id, urgency, arrival;

        Appointment(int id, int urgency, int arrival) {
            this.id = id;
            this.urgency = urgency;
            this.arrival = arrival;
        }

        public String toString() {
            return "Patient " + id + " Urgency " + urgency
                    + " Arrival " + arrival;
        }
    }

    static boolean compare(Appointment a, Appointment b) {
        if (a.urgency != b.urgency)
            return a.urgency < b.urgency;

        return a.arrival < b.arrival;
    }

    static void selectionSort(Appointment arr[]) {
        swaps = 0;

        for (int i = 0; i < arr.length - 1; i++) {
            int min = i;

            for (int j = i + 1; j < arr.length; j++) {
                if (compare(arr[j], arr[min]))
                    min = j;
            }

            if (min != i) {
                Appointment temp = arr[i];
                arr[i] = arr[min];
                arr[min] = temp;
                swaps++;
            }
        }
    }

    static void quickSort(Appointment arr[], int low, int high) {
        if (low < high) {
            int p = partition(arr, low, high);
            quickSort(arr, low, p - 1);
            quickSort(arr, p + 1, high);
        }
    }

    static int partition(Appointment arr[], int low, int high) {
        Appointment pivot = arr[high];
        int i = low - 1;

        for (int j = low; j < high; j++) {
            if (compare(arr[j], pivot)) {
                i++;

                if (i != j) {
                    Appointment temp = arr[i];
                    arr[i] = arr[j];
                    arr[j] = temp;
                    swaps++;
                }
            }
        }

        if (i + 1 != high) {
            Appointment temp = arr[i + 1];
            arr[i + 1] = arr[high];
            arr[high] = temp;
            swaps++;
        }

        return i + 1;
    }

    static Appointment[] getData() {
        return new Appointment[] {
            new Appointment(101, 3, 930),
            new Appointment(102, 1, 1000),
            new Appointment(103, 2, 900),
            new Appointment(104, 1, 830),
            new Appointment(105, 3, 845),
            new Appointment(106, 2, 1100),
            new Appointment(107, 1, 915),
            new Appointment(108, 2, 950)
        };
    }

    static void display(Appointment arr[]) {
        for (Appointment a : arr)
            System.out.println(a);
    }

    public static void main(String args[]) {

        Appointment a[] = getData();
        Appointment b[] = getData();

        long start = System.nanoTime();
        selectionSort(a);
        long selectionTime = System.nanoTime() - start;

        System.out.println("Selection Sort:");
        display(a);
        System.out.println("Swaps: " + swaps);
        System.out.println("Time: " + selectionTime / 1000000.0 + " ms");

        start = System.nanoTime();
        swaps = 0;
        quickSort(b, 0, b.length - 1);
        long quickTime = System.nanoTime() - start;

        System.out.println("\nQuick Sort:");
        display(b);
        System.out.println("Swaps: " + swaps);
        System.out.println("Time: " + quickTime / 1000000.0 + " ms");
    }
}



// output

//   Selection Sort:
// Patient 104 Urgency 1 Arrival 830
// Patient 107 Urgency 1 Arrival 915
// Patient 102 Urgency 1 Arrival 1000
// Patient 103 Urgency 2 Arrival 900
// Patient 108 Urgency 2 Arrival 950
// Patient 106 Urgency 2 Arrival 1100
// Patient 105 Urgency 3 Arrival 845
// Patient 101 Urgency 3 Arrival 930
// Swaps: 6
// Time: 0.01094 ms

// Quick Sort:
// Patient 104 Urgency 1 Arrival 830
// Patient 107 Urgency 1 Arrival 915
// Patient 102 Urgency 1 Arrival 1000
// Patient 103 Urgency 2 Arrival 900
// Patient 108 Urgency 2 Arrival 950
// Patient 106 Urgency 2 Arrival 1100
// Patient 105 Urgency 3 Arrival 845
// Patient 101 Urgency 3 Arrival 930
// Swaps: 8
// Time: 0.00659 ms

