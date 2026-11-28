# 10. Sort by set bits counts

**Category:** Sorting → Easy

## Problem

Given an array of integers, sort the array (in descending order) according to count of set bits in binary representation of array elements.

**Note:** For integers having same number of set bits in their binary representation, sort according to their position in the original array i.e., a stable sort.

**Examples:**

```
Input: arr[] = [5, 2, 3, 9, 4, 6, 7, 15, 32]
Output: [15, 7, 5, 3, 9, 6, 2, 4, 32]
Explanation: The integers in their binary representation are:
    15 - 1111
    7  - 0111
    5  - 0101
    3  - 0011
    9  - 1001
    6  - 0110
    2  - 0010
    4  - 0100
    32 - 100000
Hence the non-increasing sorted order is: {15}, {7}, {5, 3, 9, 6}, {2, 4, 32}.
```

```
Input: arr[] = [1, 2, 3, 4, 5, 6]
Output: [3, 5, 6, 1, 2, 4]
Explanation: The integers in their binary representation are:
    3  - 0011
    5  - 0101
    6  - 0110
    1  - 0001
    2  - 0010
    4  - 0100
hence the non-increasing sorted order is {3, 5, 6}, {1, 2, 4}.
```

<!-- signature:start -->
## Function Signature

```dart
List<int> sortBitsCounts(List<int> arr)
```

> **Note:** Elements with equal set-bit counts keep their original relative order (Dart's List.sort is not stable).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `sortBitsCounts([5, 2, 3, 9, 4, 6, 7, 15, 32])` → `[15, 7, 5, 3, 9, 6, 2, 4, 32]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/sort-array-according-count-set-bits/
- 💻 Practice: https://www.geeksforgeeks.org/problems/sort-by-set-bit-count1153/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting easy 10
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting easy 10`

_No solutions yet._
<!-- results:end -->
