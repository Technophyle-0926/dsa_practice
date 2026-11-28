# 5. Make two Strings Anagram Without Deletion

**Category:** String → Hard

## Problem

Given two strings **s1** and **s2** of **equal length** consisting of lowercase English letters, find the minimum number of manipulations required to make the two strings anagrams of each other. In one manipulation you may replace any one character of either string with any other lowercase letter. Deleting characters is not allowed.

Two strings are called **anagrams** if they contain the same characters with the same frequencies, but the characters may appear in a different order.

**Examples:**

```
Input: s1 = "aba", s2 = "baa"
Output: 0
Explanation: The strings are already anagrams of each other.
```

```
Input: s1 = "ddcf", s2 = "cedk"
Output: 2
Explanation: s1 has one 'd' and one 'f' that s2 lacks (and s2 has 'e' and 'k' that s1 lacks). Replacing the extra 'd' and the 'f' in s1 with 'e' and 'k' makes the two strings anagrams, so 2 manipulations are needed.
```

```
Input: s1 = "abc", s2 = "xyz"
Output: 3
Explanation: No character is shared, so every character of one string must be replaced.
```

<!-- signature:start -->
## Function Signature

```dart
int makeTwoStringsAnagramWithout(String s1, String s2)
```

> **Note:** Both strings have the same length; a manipulation replaces one character with another.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `makeTwoStringsAnagramWithout("ddcf", "cedk")` → `2`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/minimum-number-of-manipulations-required-to-make-two-strings-anagram-without-deletion-of-character/
- 💻 Practice: https://www.geeksforgeeks.org/problems/almost-equal-java/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start string hard 5
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test string hard 5`

_No solutions yet._
<!-- results:end -->
