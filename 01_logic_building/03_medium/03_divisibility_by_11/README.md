# 3. Divisibility by 11

**Category:** Logic Building → Medium

## Problem

Given a number in the form of string **s**, Check if the number is divisible by 11 or not. The input number may be large and it may not be possible to store it even if we use long long int.

**Examples:**

```
Input: s = "76945"
Output: true
Explanation: s when divided by 11 gives 0 as remainder.
```

```
Input: s = "7695"
Output: false
Explanation: s does not give 0 as remainder when divided by 11.

Input: s = "1234567589333892"
Output: true
Explanation:  s when divided by 11 gives 0 as remainder.
```

<!-- signature:start -->
## Function Signature

```dart
bool divisibility11(String s)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `divisibility11("76945")` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/check-large-number-divisible-11-not/
- 💻 Practice: https://www.geeksforgeeks.org/problems/check-if-divisible-by-114724/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building medium 3
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building medium 3`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 47/47 | 23.9 ms | 0.0 MB | 100.0 |
<!-- results:end -->
