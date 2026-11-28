# 3. 4 Sum – Find all Quadruplets

**Category:** Hashing → Hard

## Problem

Given an array **arr[]** and a target value, the task is to find all possible indexes (i, j, k, l) of quadruplets **(arr[i], arr[j], arr[k], arr[l])** whose sum is given target and all indexes in a quadruple are distinct (i != j, j != k, and k != l). We need to return indexes of a quadruple in sorted order, i.e., i < j < k < l.

**Examples:**

```
Input: arr[] = {1, 5, 3, 1, 2, 10}, target = 20
Output: [[1, 2, 4, 5]]
Explanation: Only quadruplet satisfying the conditions is arr[1] + arr[2] + arr[4] + arr[5] = 5 + 3 + 2 + 10 = 20.
```

```
Input: arr[] = {4, 5, 3, 1, 2, 4}, target = 13
Output: [[0, 1, 2, 3], [0, 2, 4, 5], [1, 2, 3, 5]]
Explanation: Three quadruplets with sum 13 are:
arr[0] + arr[1] + arr[2] + arr[3] = 4 + 5 + 3 + 1 = 13
arr[0] + arr[2] + arr[4] + arr[5] = 4 + 3 + 2 + 4 = 13
arr[1] + arr[2] + arr[3] + arr[5] = 5 + 3 + 1 + 4 = 13
```

```
Input: arr[] = {1, 1, 1, 1, 1}, target = 4
Output: [[0, 1, 2, 3], [0, 1, 2, 4], [0, 1, 3, 4], [0, 2, 3, 4], [1, 2, 3, 4]]
Explanation:
arr[0] + arr[1] + arr[2] + arr[3]  = 4
arr[0] + arr[1] + arr[2] + arr[4] = 4
arr[0] + arr[1] + arr[3] + arr[4] = 4
arr[0] + arr[2] + arr[3] + arr[4] = 4
arr[1] + arr[2] + arr[3] + arr[4] = 4
```

<!-- signature:start -->
## Function Signature

```dart
List<List<int>> solve4SumFindAllQuadruplets(List<int> arr, int target)
```

> **Note:** Each quadruplet is sorted indices [i, j, k, l]; quadruplets in lexicographic order. Return [] if no quadruplet exists.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `solve4SumFindAllQuadruplets([1, 5, 3, 1, 2, 10], 20)` → `[[1, 2, 4, 5]]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-all-distinct-quadruplets-in-an-array-that-sum-up-to-a-given-value/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start hashing hard 3
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test hashing hard 3`

_No solutions yet._
<!-- results:end -->
