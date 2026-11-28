# 25. Find array such that no subarray has xor zero or Y

**Category:** Bitwise Algorithms → Medium

## Problem

Given two integers **X** (1 ? X ? 15) and **Y**. The task is to find an array of the maximum possible length **N** such that all the elements in the array lie in between **1** and **2^X** and there exists no subarray such that xor value of the subarray is either **0** or **Y**. If there exist multiple answers then print any one of them. If no such array exists then print **-1**
**Examples:**

```
Input: X = 3, Y = 5
Output: 1 3 1
(1 ^ 3) = 2
(3 ^ 1) = 2
(1 ^ 3 ^ 1) = 3
Input: X = 1, Y = 1
Output: -1
```

<!-- signature:start -->
## Function Signature

```dart
List<int> findArraySuchThatNo(int x, int y)
```

> **Note:** Elements must be in 1..2^x − 1 (strictly less than 2^x). Any valid maximum-length array is accepted; return [-1] if none exists.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `findArraySuchThatNo(3, 5)` → `[1, 3, 1]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-array-such-that-no-subarray-has-xor-zero-or-y/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms medium 25
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms medium 25`

_No solutions yet._
<!-- results:end -->
