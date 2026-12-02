# 6. Closest Number

**Category:** Logic Building → Basic

## Problem

Given two integers **n** and **m** (m != 0). Find the number closest to **n** and divisible by **m**. If there is more than one such number, then output the one having maximum absolute value.

**Examples:**

```
Input: n = 13, m = 4
Output: 12
Explanation: 12 is the closest to 13, divisible by 4.
```

```
Input: n = -15, m = 6
Output: -18
Explanation: Both -12 and -18 are closest to -15, but -18 has the maximum absolute value.
```

<!-- signature:start -->
## Function Signature

```dart
int closestNumber(int n, int m)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `closestNumber(13, 4)` → `12`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-number-closest-n-divisible-m/
- 💻 Practice: https://www.geeksforgeeks.org/problems/closest-number5728/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building basic 6
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building basic 6`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 51/51 | 0.00 ms | 0.0 MB | 100.0 |
| 2 | Technophyle-0926 | ✅ 51/51 | 0.00 ms | 0.0 MB | 100.0 |
<!-- results:end -->
