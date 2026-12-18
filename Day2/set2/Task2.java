
import java.util.*;

public class Task2 {

    static String normalize(String policy, String date) {
        return policy.replaceAll("\\s+", "").toLowerCase()
                + "|" +
                date.replaceAll("\\s+", "").toLowerCase();
    }

    static void checkDuplicates(String[][] claims) {

        HashSet<String> set = new HashSet<>();

        for (String[] claim : claims) {

            String key = normalize(claim[0], claim[1]);

            if (set.contains(key)) {
                System.out.println("Duplicate Claim: " + key);
            } else {
                set.add(key);
                System.out.println("New Claim: " + key);
            }
        }
    }

    public static void main(String[] args) {

        String[][] claims = {
            {"POL123", "2026-12-10"},
            {"POL456", "2026-12-11"},
            {" pol123 ", "2026-12-10"},
            {"POL789", "2026-12-12"}
        };

        checkDuplicates(claims);
    }
}




// output



//   New Claim: pol123|2026-12-10
// New Claim: pol456|2026-12-11
// Duplicate Claim: pol123|2026-12-10
// New Claim: pol789|2026-12-12

  
