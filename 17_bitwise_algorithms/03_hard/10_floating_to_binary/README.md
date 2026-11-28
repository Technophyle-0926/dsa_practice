# 10. Floating to Binary

**Category:** Bitwise Algorithms → Hard

## Problem

The task of converting a floating-point number to its binary representation involves representing the number in the IEEE 754 format, which consists of a sign bit, an exponent and a mantissa. **For example**, given the floating-point number 10.75, its IEEE 754 32-bit binary representation is "01000001001011000000000000000000".

<!-- signature:start -->
## Function Signature

```dart
String floatToBinary(double x)
```

> **Note:** Return the 32-bit IEEE 754 single-precision bit string (1 sign, 8 exponent, 23 mantissa bits). x is 0 or a normal value exactly representable as a 32-bit float (no rounding, no subnormals).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `floatToBinary(10.75)` → `"01000001001011000000000000000000"`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/python/python-program-to-convert-floating-to-binary/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms hard 10
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms hard 10`

_No solutions yet._
<!-- results:end -->
