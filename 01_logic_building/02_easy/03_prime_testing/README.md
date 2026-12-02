# 3. Prime Testing

**Category:** Logic Building → Easy

## Problem

Given a number **n**, check whether it is a prime number or not.
**Note:** A prime number is a number greater than 1 that has no positive divisors other than 1 and itself.

```
Input: `n = 7`
Output: `true`
Explanation: 7 is a prime number because it is greater than 1 and has no divisors other than 1 and itself.
```

```
Input: `n = 25`
Output: `false`
Explanation: 25 is not a prime number because it is divisible by 5 (25 = 5 × 5), so it has divisors other than 1 and itself.
```

```
Input: n = 1
Output: false
Explanation: 1 has only one divisor (1 itself), which is not sufficient for it to be considered prime.
```

```
For Visual: Prime Number Checker Utility
```

<!-- signature:start -->
## Function Signature

```dart
bool isPrime(int n)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `isPrime(7)` → `true`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/introduction-to-primality-test-and-school-method/
- 💻 Practice: https://www.geeksforgeeks.org/problems/prime-number2314/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start logic_building easy 3
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test logic_building easy 3`

| # | Contributor | Result | Time | Extra memory | Points |
|---|---|---|---|---|---|
| 1 | Technophyle-0926 | ✅ 60/60 | 2.19 ms | 0.0 MB | 100.0 |
| 2 | Cosmic-Dev01 | ✅ 60/60 | 3.27 ms | 0.0 MB | 67.0 |
<!-- results:end -->
