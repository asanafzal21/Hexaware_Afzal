
public class Task4 {

    static void longestRun(int[] claims) {

        int count = 0;
        int max = 0;

        for (int value : claims) {

            if (value > 100) {
                count++;
                max = Math.max(max, count);
            } else {
                count = 0;
            }
        }

        System.out.println("Longest Consecutive Days: " + max);
    }

    public static void main(String[] args) {

        int[] claims = {
            80, 120, 130, 150, 90,
            140, 160, 170, 180, 70
        };

        longestRun(claims);
    }
}


// output

//   Longest Consecutive Days: 4
