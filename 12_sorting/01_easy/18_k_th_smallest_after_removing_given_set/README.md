# 18. K-th smallest after removing given Set

**Category:** Sorting → Easy

## Problem

Given an array **arr[]** of **distinct** positive integers and a positive integer **k**. Consider an infinite sequence of natural numbers starting from 1. The task is to remove all elements present in arr[] from this sequence.

Find the k-th smallest number in the remaining sequence.

**Note:** Your solution must run in O(1) auxiliary space.

**Examples:**

```
Input: arr[] = [1, 9, 5, 2], k = 6
Output: 10
Explanation: After removing [1, 2, 5, 9] from the natural numbers, the remaining sequence is: 3, 4, 6, 7, 8, 10, 11, .... and so on. The 6th number in this sequence is 10, so the answer is 10.
```

```
Input: arr[] = [1, 2, 3, 4], k = 1
Output: 5
Explanation: After removing [1, 2, 3, 4] from the natural numbers, the remaining sequence is: 5, 6, 7, .... and so on. The 1st number in the sequence is 5, so the answer is 5.
```

<!-- signature:start -->
## Function Signature

```dart
int kThSmallestAfterRemoving(List<int> arr, int k)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `kThSmallestAfterRemoving([1, 9, 5, 2], 6)` → `10`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/k-th-smallest-element-removing-integers-natural-numbers/
- 💻 Practice: https://www.geeksforgeeks.org/problems/k-th-missing-element-in-natural-numbers/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting easy 18
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting easy 18`

_No solutions yet._
<!-- results:end -->
