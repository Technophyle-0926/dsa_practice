# 11. Roman to Integer

**Category:** String → Medium

## Problem

Given a string s representing a Roman numeral, find it's corresponding integer value.
Roman numerals are formed using the following symbols: I = 1, V = 5, X = 10, L = 50, C = 100, D = 500, and M = 1000.
Numbers are typically formed by combining these symbols from left to right, adding or subtracting their values based on specific rules.

**Examples:**

```
Input: s = "IX"
Output: 9
Explanation: I (1) comes before a larger symbol X (10), so it is subtracted: 10 - 1 = 9.
```

```
Input: s = "XL"
Output: 40
Explanation: X (10) comes before a larger symbol L (50), so it is subtracted: 50 - 10 = 40.
```

```
Input: s = "MCMIV"
Output: 1904
Explanation: M = 1000, CM = 900, IV = 4, so 1000 + 900 + 4 = 1904.
```

<!-- signature:start -->
## Function Signature

```dart
int romanToInteger(String s)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `romanToInteger("MCMIV")` → `1904`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/roman-number-to-integer/
- 💻 Practice: https://www.geeksforgeeks.org/problems/roman-number-to-integer3201/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start string medium 11
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test string medium 11`

_No solutions yet._
<!-- results:end -->
