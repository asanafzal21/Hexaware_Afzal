
import java.util.*;

public class Task5 {

    static void merge(int[] a, int[] b) {

        int i = 0, j = 0, k = 0;

        int[] result = new int[a.length + b.length];

        while (i < a.length && j < b.length) {

            if (a[i] <= b[j]) {
                result[k++] = a[i++];
            } else {
                result[k++] = b[j++];
            }
        }

        while (i < a.length)
            result[k++] = a[i++];

        while (j < b.length)
            result[k++] = b[j++];

        System.out.println(Arrays.toString(result));
    }

    public static void main(String[] args) {

        int[] office1 = {10, 30, 50, 70};
        int[] office2 = {20, 40, 60, 80};

        merge(office1, office2);
    }
}



// output

//   [10, 20, 30, 40, 50, 60, 70, 80]

  
