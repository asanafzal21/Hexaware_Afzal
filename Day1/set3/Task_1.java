
public class Task_1 {

    static int linearSearch(int arr[], int target) {
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] == target)
                return i;
        }
        return -1;
    }

    static int binarySearch(int arr[], int target) {
        int low = 0, high = arr.length - 1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (arr[mid] == target)
                return mid;
            else if (arr[mid] < target)
                low = mid + 1;
            else
                high = mid - 1;
        }
        return -1;
    }

    public static void main(String args[]) {

        int arr[] = new int[20000];

        for (int i = 0; i < arr.length; i++) {
            arr[i] = 10001 + i;
        }

        int search[] = new int[1000];

        for (int i = 0; i < 1000; i++) {
            search[i] = 10001 + i * 10;
        }

        long start = System.nanoTime();

        for (int id : search)
            linearSearch(arr, id);

        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int id : search)
            binarySearch(arr, id);

        long binaryTime = System.nanoTime() - start;

        System.out.println("Patient Records: " + arr.length);
        System.out.println("Total Lookups: " + search.length);

        System.out.println("Linear Search Time: "
                + linearTime / 1000000.0 + " ms");

        System.out.println("Binary Search Time: "
                + binaryTime / 1000000.0 + " ms");

        System.out.println("Linear Search Result: "
                + linearSearch(arr, 15001));

        System.out.println("Binary Search Result: "
                + binarySearch(arr, 15001));
    }
}





// output

//   Patient Records: 20000
// Total Lookups: 1000
// Linear Search Time: 65.110286 ms
// Binary Search Time: 0.53345 ms
// Linear Search Result: 5000
// Binary Search Result: 5000
