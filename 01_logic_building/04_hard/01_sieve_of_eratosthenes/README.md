# 1. Sieve of Eratosthenes

**Category:** Logic Building → Hard

## Problem

Given a number **n**, find all prime numbers less than or equal to n.

**Examples:**

```
Input: n = 10
Output: [2, 3, 5, 7]
Explanation: The prime numbers up to 10 obtained by Sieve of Eratosthenes are [2, 3, 5, 7].
```

```
Input: n = 35
Output: [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
Explanation: The prime numbers up to 35 obtained by Sieve of Eratosthenes are [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31].
```

<!-- signature:start -->
## Function Signature

```dart
List<int> sieveEratosthenes(int n)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `sieveEratosthenes(10)` → `[2, 3, 5, 7]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/sieve-of-eratosthenes/
- 💻 Practice: https://www.geeksforgeeks.org/problems/sieve-of-eratosthenes5242/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building hard 1
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building hard 1`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Cosmic-Dev01 | ✅ 38/38 | 403 ms | 20.7 MB | 100.0 |
<!-- results:end -->
