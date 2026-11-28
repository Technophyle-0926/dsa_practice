# 12. Distincts in every window of size k

**Category:** Hashing → Medium

## Problem

Given an integer array **arr[]** and a number **k**. Find the count of distinct elements in every window of size k in the array.

**Examples:**

```
Input: arr[] = [1, 2, 1, 3, 4, 2, 3], k = 4
Output: [3, 4, 4, 3]
Explanation:
First window is [1, 2, 1, 3], count of distinct numbers is 3.
Second window is [2, 1, 3, 4] count of distinct numbers is 4.
Third window is [1, 3, 4, 2] count of distinct numbers is 4.
Fourth window is [3, 4, 2, 3] count of distinct numbers is 3.
```

```
Input: arr[] = [4, 1, 1], k = 2
Output: [2, 1]
Explanation:
First window is [4, 1], count of distinct numbers is 2.
Second window is [1, 1], count of distinct numbers is 1.
```

```
Input: arr[] = [1, 1, 1, 1, 1], k = 3
Output: [1, 1, 1]
Explanation: Every window of size 3 in the array [1, 1, 1, 1, 1], contains only the element 1, so the number of distinct elements in each window is 1.
```

<!-- signature:start -->
## Function Signature

```dart
List<int> distinctsEveryWindowSizeK(List<int> arr, int k)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `distinctsEveryWindowSizeK([1, 2, 1, 3, 4, 2, 3], 4)` → `[3, 4, 4, 3]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/count-distinct-elements-in-every-window-of-size-k/
- 💻 Practice: https://www.geeksforgeeks.org/problems/count-distinct-elements-in-every-window/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start hashing medium 12
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test hashing medium 12`

_No solutions yet._
<!-- results:end -->
