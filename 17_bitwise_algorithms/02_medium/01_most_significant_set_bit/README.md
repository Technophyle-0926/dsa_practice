# 1. Most Significant Set Bit

**Category:** Bitwise Algorithms → Medium

## Problem

Given a number, find the greatest power of two less than or equal to the given number or find the most significant bit number .

**Examples:**

```
Input: 10
Output: 8
Explanation:
Greatest number which is a Power of 2 less than 10 is 8
Binary representation of 10 is 1010
The most significant bit corresponds to decimal number 8.
```

```
Input: 18
Output: 16
```

A **simple solution** is to one by one divide n by 2 until it becomes 0 and increment a count while doing this. This count actually represents the position of MSB.

**Time Complexity:** O(logn)
**Auxiliary Space:** O(1)

An **efficient solution** for a fixed size integer (say 32 bits) is to one by one set bits, then add 1 so that only the bit after MSB is set. Finally right shift by 1 and return the answer. This solution does not require any condition checking.

<!-- signature:start -->
## Function Signature

```dart
int mostSignificantBit(int n)
```

> **Note:** Return the value of the most significant set bit, not its position, e.g. 10 -> 8 (n itself if n is a power of two). Return 0 for n = 0.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `mostSignificantBit(10)` → `8`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-significant-set-bit-number/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms medium 1
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms medium 1`

_No solutions yet._
<!-- results:end -->
