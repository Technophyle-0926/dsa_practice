# 1. Lexicographic Rank of a String

**Category:** String → Hard

## Problem

Given a string **s** consisting of distinct lowercase characters, find its rank among all its permutations when sorted lexicographically.

**Examples:**

```
Input: s = "acb"
Output: 2
Explanation: If all the permutations of the string are arranged lexicographically they will be "abc", "acb", "bac", "bca", "cab", "cba". From here it can be clearly seen that the rank of s is 2.
```

```
Input: s = "string"
Output: 598
```

```
Input: s = "cba"
Output: 6
```

<!-- signature:start -->
## Function Signature

```dart
int lexicographicRankString(String s)
```

> **Note:** s has at most 20 distinct letters; return the exact rank (it fits in a 64-bit int, no modulo).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `lexicographicRankString("acb")` → `2`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/lexicographic-rank-of-a-string/
- 💻 Practice: https://www.geeksforgeeks.org/problems/rank-the-permutations2229/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start string hard 1
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test string hard 1`

_No solutions yet._
<!-- results:end -->
