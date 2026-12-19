# 4. Divisibility by 13

**Category:** Logic Building → Medium

## Problem

Given a number **s** represented as a string, determine whether the integer it represents is divisible by 13 or not.

**Examples :**

```
Input: s = "2911285"
Output: true
Explanation: 2911285 / 13 = 223945, which is a whole number with no remainder.
```

```
Input: s = "27"
Output: false
Explanation: 27 / 13 ≈ 2.0769..., which is not a whole number (there is a remainder).
```

<!-- signature:start -->
## Function Signature

```dart
bool divisibility13(String s)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `divisibility13("2911285")` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/check-large-number-divisible-13-not/
- 💻 Practice: https://www.geeksforgeeks.org/problems/divisible-by-13/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building medium 4
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building medium 4`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 53/53 | 13.4 ms | 0.0 MB | 100.0 |
<!-- results:end -->
