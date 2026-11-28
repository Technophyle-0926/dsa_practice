# 17. Min Unsorted Subarray to make array sorted

**Category:** Sorting → Medium

## Problem

Given an unsorted array **arr[]**. Find the subarray a**rr[s...e]** such that sorting this subarray makes the whole array sorted.

**Note:** If the given array is already sorted then return **[0, 0]**.

**Examples:**

```
Input: arr[] = [10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60]
Output: [3, 8]
Explanation: Sorting subarray starting from index 3 and ending at index 8 results in sorted array. Initial array: [10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60], Final array: [10, 12, 20, 25, 30, 31, 32, 35, 40, 50, 60](After sorting the bold part).
```

```
Input: arr[] = [0, 1, 15, 25, 6, 7, 30, 40, 50]
Output: [2, 5]
Explanation: Sorting subarray starting from index 2 and ending at index 5 results in sorted array. Initial array: [0, 1, 15, 25, 6, 7, 30, 40, 50], Final array: [0, 1, 6, 7, 15, 25, 30, 40, 50](After sorting the bold part).
```

```
Input: arr[] = [30, 20, 10]
Output: [0, 2]
Explanation: We need to sort the whole array to make it sorted
```

<!-- signature:start -->
## Function Signature

```dart
List<int> minUnsortedSubarrayMakeArray(List<int> arr)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `minUnsortedSubarrayMakeArray([10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60])` → `[3, 8]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/minimum-length-unsorted-subarray-sorting-which-makes-the-complete-array-sorted/
- 💻 Practice: https://www.geeksforgeeks.org/problems/length-unsorted-subarray3022/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting medium 17
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting medium 17`

_No solutions yet._
<!-- results:end -->
