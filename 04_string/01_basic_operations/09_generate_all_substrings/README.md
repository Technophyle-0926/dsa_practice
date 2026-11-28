# 9. Generate all Substrings

**Category:** String → Basic Operations

## Problem

Given a string s, containing lowercase alphabetical characters. The task is to print all non-empty substrings of the given string.

**Examples :**

```
Input :  s = "abc"
Output :  "a", "ab", "abc", "b", "bc", "c"
```

```
Input :  s = "ab"
Output :  "a",  "ab",  "b"
```

```
Input :  s = "a"
Output :  "a"
```

<!-- signature:start -->
## Function Signature

```dart
List<String> generateAllSubstrings(String s)
```

> **Note:** Ordered by start index, then by increasing length. Duplicates are kept (|s|(|s|+1)/2 strings in total).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `generateAllSubstrings("abc")` → `["a", "ab", "abc", "b", "bc", "c"]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/program-print-substrings-given-string/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start string basic_operations 9
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test string basic_operations 9`

_No solutions yet._
<!-- results:end -->
