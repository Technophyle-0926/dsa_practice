# 9. Subarray with given sum

**Category:** Hashing → Medium

## Problem

Given an array of integers **arr[]** and an integer **k**, find the starting and ending indices of a contiguous subarray whose sum is equal to k. If multiple subarrays have a sum equal to k, return the indices of any one of them. If no such subarray exists, return [-1, -1].

**Examples:**

```
Input: arr[] = [1, 4, 20, 3, 10, 5], k = 33
Output: [2, 4]
Explanation: Sum of elements between indices 2 and 4 is 20 + 3 + 10 = 33
```

```
Input: arr[] = [2, 12, -2, -20, 10], k = -10
Output: [1, 3]
Explanation: Sum of elements between indices 1 and 3 is 12 - 2 - 20 = -10
```

```
Input: arr[] = [-10, 0, 2, -2, -20, 10], k = 20
Output: [-1, -1]
Explanation: There is no subarray with the given sum
```

<!-- signature:start -->
## Function Signature

```dart
List<int> subarrayWithGivenSum(List<int> arr, int k)
```

> **Note:** Return 0-based [start, end] of any subarray summing to k, or [-1, -1] if none.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `subarrayWithGivenSum([1, 4, 20, 3, 10, 5], 33)` → `[2, 4]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-subarray-with-given-sum-in-array-of-integers/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start hashing medium 9
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test hashing medium 9`

_No solutions yet._
<!-- results:end -->
