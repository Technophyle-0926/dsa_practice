# 6. Bitmasking and Dynamic Programming

**Category:** Bitwise Algorithms → Hard

## Problem

Given a **2D grid of characters** representing a town where **'*'** represents the **houses**, **'x'** represents the **blockage**,  **'.'** represents the **vacant street** area and **'o'** represents the starting position. The task is to determine the **minimum** distance to be moved to visit all the houses if possible otherwise **return -1**. We can only move to **adjacent cells** that share exactly **1 edge** with the current cell and we can visit a house **twice** or more.

**Prerequisites**:

- DP and formation of DP transition relation
- Bitmasking in DP
- Traveling Salesman problem

**Examples:**

```
Input:
. . . . . . .
. o . . . * .
. . . . . . .
. * . . . * .
. . . . . . .
Output: 8
Explanation: o → (3,1) takes 2 moves, → (3,5) takes 4, → (1,5) takes 2. No return to the start.
```

```
Input:
* . x *
. o x .
. . x .
. . . .
Output: 11
Explanation: o → (0,0) takes 2 moves, then around the wall to (0,3) takes 9. Visiting (0,3) first costs 7 + 9 = 16.
```

<!-- signature:start -->
## Function Signature

```dart
int minDistanceVisitAllHouses(List<List<String>> grid)
```

> **Note:** Grid cells are 'o' (start, exactly one), '*' (house, at most 10), 'x' (blocked), '.' (street); the grid is at most 20×20. The walk does not need to return to 'o'. Return the minimum number of moves, 0 if there are no houses, or -1 if some house is unreachable.

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `minDistanceVisitAllHouses([['o', '.', '*'], ['x', '.', 'x'], ['*', '.', '*']])` → `8`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/bitmasking-dynamic-programming-set-2-tsp/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start bitwise_algorithms hard 6
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test bitwise_algorithms hard 6`

_No solutions yet._
<!-- results:end -->
