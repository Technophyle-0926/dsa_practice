# 1. Merge Without Extra Space

**Category:** Sorting → Hard

## Problem

Given two sorted arrays **a[]** and **b[]** of size **n** and **m** respectively, merge both the arrays and rearrange the elements such that the smallest **n** elements are in **a[]** and the remaining **m** elements are in **b[]**. All elements in a[] and b[] should be in sorted order.

**Examples:**

```
Input: a[] = [2, 4, 7, 10], b[] = [2, 3]
Output: a[] = [2, 2, 3, 4], b[] = [7, 10]
Explanation: Combined sorted array = [2, 2, 3, 4, 7, 10], array a[] contains smallest 4 elements: 2, 2, 3 and 4, and array b[] contains remaining 2 elements: 7, 10.
```

```
Input: a[] = [1, 5, 9, 10, 15, 20], b[] = [2, 3, 8, 13]
Output: a[] = [1, 2, 3, 5, 8, 9], b[] = [10, 13, 15, 20]
Explanation: Combined sorted array = [1, 2, 3, 5, 8, 9, 10, 13, 15, 20], array a[] contains smallest 6 elements: 1, 2, 3, 5, 8 and 9, and array b[] contains remaining 4 elements: 10, 13, 15, 20.
```

```
Input: a[] = [0, 1], b[] = [2, 3]
Output: a[] = [0, 1], b[] = [2, 3]
Explanation: Combined sorted array = [0, 1, 2, 3], array a[] contains smallest 2 elements: 0 and 1, and array b[] contains remaining 2 elements: 2 and 3.
```

<!-- signature:start -->
## Function Signature

```dart
List<List<int>> mergeWithoutExtraSpace(List<int> a, List<int> b)
```

> **Note:** Returns [a, b] after the merge.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `mergeWithoutExtraSpace([2, 4, 7, 10], [2, 3])` → `[[2, 2, 3, 4], [7, 10]]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/merge-two-sorted-arrays-o1-extra-space/
- 💻 Practice: https://www.geeksforgeeks.org/problems/merge-two-sorted-arrays-1587115620/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting hard 1
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting hard 1`

_No solutions yet._
<!-- results:end -->
