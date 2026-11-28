# 4. Maximum intervals overlap

**Category:** Sorting → Medium

## Problem

Consider a big party where a log register for guest's entry and exit times is maintained. Find the time at which there are maximum guests in the party. Given the **Entry(Entry[])** and **Exit (Exit[])** times of individuals at a place.

**Note:** Entries in the register are not in sorted order.

**Examples:**

```
Input: Entry[] = [1, 2, 9, 5, 5]
       Exit[]  = [4, 5, 12, 9, 12]
Output: [3, 5]
Explanation: The maximum number of guests is 3, first reached at time 5 (a guest leaving at 5 is still present at 5).
```

```
Input: Entry[] = [3, 1, 5, 8, 6]
       Exit[]  = [7, 6, 9, 10, 8]
Output: [4, 6]
Explanation: At time 6 the guests [3,7], [1,6], [5,9] and [6,8] are all present.
```

```
Input: Entry[] = [2, 3, 5, 7, 8]
       Exit[]  = [4, 6, 8, 9, 10]
Output: [3, 8]
Explanation: At time 8 the guests [5,8], [7,9] and [8,10] are all present.
```

<!-- signature:start -->
## Function Signature

```dart
List<int> maximumIntervalsOverlap(List<int> entry, List<int> exit)
```

> **Note:** Returns [maxGuests, earliest time at which that maximum occurs]. A guest is present from entry time to exit time inclusive, so a guest entering at time t overlaps one leaving at t.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `maximumIntervalsOverlap([1, 2, 9, 5, 5], [4, 5, 12, 9, 12])` → `[3, 5]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-the-point-where-maximum-intervals-overlap/
- 💻 Practice: https://www.geeksforgeeks.org/problems/maximum-intervals-overlap5708/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting medium 4
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting medium 4`

_No solutions yet._
<!-- results:end -->
