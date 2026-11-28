# 8. Check if any two intervals overlap

**Category:** Sorting → Easy

## Problem

An interval is represented as a combination of start time and end time. Given a set of intervals, check if any two intervals intersect.

**Examples:**

```
Input:  arr[] = [[1, 3], [5, 7], [2, 4], [6, 8]]
Output: true
Explanation: The intervals {1, 3} and {2, 4} overlap

Input:  arr[] = [[1, 3], [7, 9], [4, 6], [10, 13]]
Output: false
Explanation: No pair of intervals overlap.
```

<!-- signature:start -->
## Function Signature

```dart
bool checkIfAnyTwoIntervals(List<List<int>> arr)
```

> **Note:** Intervals are closed: two intervals that only touch at an endpoint (e.g. [1, 3] and [3, 5]) count as overlapping.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `checkIfAnyTwoIntervals([[1, 3], [5, 7], [2, 4], [6, 8]])` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/check-if-any-two-intervals-overlap-among-a-given-set-of-intervals/
- 💻 Practice: https://www.geeksforgeeks.org/problems/overlapping-intervals--174556/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting easy 8
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting easy 8`

_No solutions yet._
<!-- results:end -->
