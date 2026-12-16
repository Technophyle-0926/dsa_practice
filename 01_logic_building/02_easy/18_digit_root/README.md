# 18. Digit Root

**Category:** Logic Building → Easy

## Problem

Given a number **n**, find the **digital root** of n. Digital Root of a number is the recursive sum of its digits until we get a single digit number.

**Examples :**

```
Input: n = 1
Output:  1
Explanation: Digital root of 1 is 1.

Input: n = 99999
Output: 9
Explanation: The sum of digits of 99999 is 45 which is not a single digit number, hence the sum of digits of 45 is 9 which is a single digit number.
```

<!-- signature:start -->
## Function Signature

```dart
int digitRoot(int n)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `digitRoot(1)` → `1`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/digital-rootrepeated-digital-sum-given-integer/
- 💻 Practice: https://www.geeksforgeeks.org/problems/digital-root/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building easy 18
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building easy 18`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 46/46 | 0.00 ms | 0.0 MB | 100.0 |
| 2 | Technophyle-0926 | ✅ 46/46 | 0.00 ms | 0.0 MB | 100.0 |
<!-- results:end -->
