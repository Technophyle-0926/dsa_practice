# 10. Sort a linked list of 0s, 1s and 2s

**Category:** Sorting → Medium

## Problem

Given a **head** of linked list containing nodes with values **0**, **1**, and **2** only, rearrange the list so that all 0s appear first, followed by all 1s, and then all 2s at the end, while maintaining the relative order within each group.

**Examples:**

```
Input: 1 -> 2 -> 2 -> 1 -> 2 -> 0 -> 2 -> 2
Output: 0 -> 1 -> 1 -> 2 -> 2 -> 2 -> 2 -> 2
Explanation: All the 0s are segregated to the left end of the linked list, 2s to the right end of the list, and 1s in between.
```

```
Input: 2 -> 2 -> 0 -> 1
Output: 0 -> 1 -> 2 -> 2
Explanation: After arranging all the 0s, 1s and 2s in the given format, the output will be 0 -> 1 -> 2 -> 2.
```

<!-- signature:start -->
## Function Signature

```dart
ListNode? sortLinkedList012(ListNode? head)
```

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `sortLinkedList012(ListNode.fromList([1, 2, 2, 1, 2, 0, 2, 2]))` → `0 -> 1 -> 1 -> 2 -> 2 -> 2 -> 2 -> 2`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/sort-a-linked-list-of-0s-1s-or-2s/
- 💻 Practice: https://www.geeksforgeeks.org/problems/given-a-linked-list-of-0s-1s-and-2s-sort-it/1

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start sorting medium 10
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test sorting medium 10`

_No solutions yet._
<!-- results:end -->
