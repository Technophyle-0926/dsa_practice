# 16. Armstrong Number

**Category:** Logic Building → Easy

## Problem

Given a positive integer **n**, find whether it is an Armstrong number or not.

An Armstrong number is a number whose sum of its digits, each raised to the power of the total number of digits, is equal to the original number.

**Examples:**

```
Input: n = 153
Output: true
Explanation: 1^3 + 5^3 + 3^3 = 1 + 125 + 27 = 153.
```

```
Input: n = 9474
Output: true
Explanation: 9^4 + 4^4 + 7^4 + 4^4 = 6561 + 256 + 2401 + 256 = 9474
```

```
Input: n = 123
Output: false
Explanation: 1³ + 2³ + 3³ = 1 + 8 + 27 = 36
```

<!-- signature:start -->
## Function Signature

```dart
bool armstrongNumber(int n)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `armstrongNumber(153)` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/program-for-armstrong-numbers/
- 💻 Practice: https://www.geeksforgeeks.org/problems/armstrong-numbers2727/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building easy 16
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building easy 16`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 73/73 | 0.00 ms | 0.0 MB | 100.0 |
| 2 | Technophyle-0926 | ✅ 73/73 | 0.00 ms | 0.0 MB | 100.0 |
<!-- results:end -->
