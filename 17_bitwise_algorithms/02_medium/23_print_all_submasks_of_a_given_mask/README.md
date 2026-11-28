# 23. Print all submasks of a given mask

**Category:** Bitwise Algorithms → Medium

## Problem

Given an integer **N**, the task is to print all the subsets of the set formed by the set bits present in the binary representation of **N**.

**Examples:**

```
Input: N = 5
Output: 5 4 1
Explanation:
Binary representation of N is "101", Therefore all the required subsets are {"101", "100", "001", "000"}.
```

```
Input: N = 25
Output: 25 24 17 16 9 8 1
Explanation:
Binary representation of N is "11001". Therefore, all the required subsets are {"11001", "11000", "10001", "10000", "01001", "01000", "0001", "0000"}.
```

<!-- signature:start -->
## Function Signature

```dart
List<int> printAllSubmasksGivenMask(int n)
```

> **Note:** All non-zero submasks of n in descending order.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `printAllSubmasksGivenMask(5)` → `[5, 4, 1]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/print-all-submasks-of-a-given-mask/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms medium 23
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms medium 23`

_No solutions yet._
<!-- results:end -->
