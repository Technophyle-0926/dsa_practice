# 12. Check for Equal

**Category:** Bitwise Algorithms → Easy

## Problem

Given two numbers, the task is to check if two numbers are equal without using Arithmetic and Comparison Operators or String functions.

**Examples:**

```
Input: a = 10, b = 10
Output: true
Explanation: Both numbers are equal, so a ^ b = 0.
```

```
Input: a = 5, b = 7
Output: false
Explanation: The numbers differ, so a ^ b = 2, which is non-zero.
```

<!-- signature:start -->
## Function Signature

```dart
bool checkEqual(int a, int b)
```

> **Note:** Return true if a == b, without arithmetic or comparison operators (e.g. using XOR).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `checkEqual(10, 10)` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/check-if-two-numbers-are-equal-without-using-arithmetic-and-comparison-operators/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms easy 12
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms easy 12`

_No solutions yet._
<!-- results:end -->
