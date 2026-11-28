# 4. 3 Sum – Find All Triplets with Zero Sum

**Category:** Hashing → Medium

## Problem

Given an array **arr[]**, the task is to find all possible indices **{i, j, k}** of triplet **arr[i], arr[j], arr[k]** such that their sum is equal to **zero** and all indices in a triplet should be distinct (i != j, j != k, k != i). We need to return indices of a triplet in sorted order, i.e., i < j < k.

**Examples:**

```
Input: arr[] = [0, -1, 2, -3, 1]
Output: [[0, 1, 4], [2, 3, 4]]
Explanation:  Two triplets with sum 0 are:
arr[0] + arr[1] + arr[4] = 0 + (-1) + 1 = 0
arr[2] + arr[3] + arr[4] = 2 + (-3) + 1 = 0
```

```
Input: arr[] = [1, -2, 1, 0, 5]
Output: [[0, 1, 2]]
Explanation: Only triplet which satisfies the condition is arr[0] + arr[1] + arr[2] = 1 + (-2) + 1 = 0
```

```
Input: arr[] = [2, 3, 1, 0, 5]
Output: []
Explanation: There is no triplet with sum 0.
```

<!-- signature:start -->
## Function Signature

```dart
List<List<int>> solve3SumFindAllTriplets(List<int> arr)
```

> **Note:** Return each triplet as [i, j, k] with i < j < k; the triplets may be in any order.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `solve3SumFindAllTriplets([0, -1, 2, -3, 1])` → `[[0, 1, 4], [2, 3, 4]]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-triplets-array-whose-sum-equal-zero/
- 💻 Practice: https://www.geeksforgeeks.org/problems/find-all-triplets-with-zero-sum/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start hashing medium 4
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test hashing medium 4`

_No solutions yet._
<!-- results:end -->
