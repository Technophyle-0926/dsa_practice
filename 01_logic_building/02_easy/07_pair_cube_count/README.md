# 7. Pair Cube Count

**Category:** Logic Building → Easy

## Problem

Given n, count all 'a' and 'b' that satisfy the condition a^3 + b^3 = n. Where (a, b) and (b, a) are considered two different pairs

**Examples:**

```
Input: n = 9
Output: 2
Explanation: 1^3 + 2^3 = 9 and 2^3 + 1^3 = 9
```

```
Input: n = 28
Output: 2
Explanation: 1^3 + 3^3 = 28 and 3^3 + 1^3 = 28
```

<!-- signature:start -->
## Function Signature

```dart
int pairCubeCount(int n)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `pairCubeCount(9)` → `2`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/count-pairs-a-b-whose-sum-of-cubes-is-n-a3-b3-n/
- 💻 Practice: https://www.geeksforgeeks.org/problems/pair-cube-count4132/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building easy 7
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building easy 7`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Technophyle-0926 | ✅ 42/42 | 2.54 ms | 0.0 MB | 100.0 |
| 2 | Cosmic-Dev01 | ✅ 42/42 | 42.4 ms | 0.0 MB | 6.0 |
<!-- results:end -->
