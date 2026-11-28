# 4. Collections.binarySearch() in Java

**Category:** Searching → Binary Search Implementations

## Problem

Collections.binarySearch() is a method in Java used to search for an element in a sorted List using the binary search algorithm. It returns the index of the element if found, otherwise it returns a negative value indicating the insertion point.

- Works on a sorted list only for accurate results.
- Supports both natural ordering and custom sorting using Comparator.

### Syntax

**Used for Natural Order:**

- Searches the specified key in a list sorted in ascending order
- Elements must implement Comparable

```
public static <T> int binarySearch(List<? extends Comparable<? super T>> list, T key)
```

**Used for Custom Order:**

- Searches the key using a custom sorting order defined by Comparator
- The list must be sorted using the same comparator before calling this method

```
public static <T> int binarySearch(List<? extends T> list, T key, Comparator<? super T> c)
```

### Return Value

- If the element is found -> returns its index (≥ 0)
- If the element is not found returns:

```
-(insertion point) - 1
```

- **Negative value:** Returned when the element is not found in the list.
- **Insertion point:** The index where the element would be inserted to maintain the sorted order of the list. It also helps preserve the correct position where the element should be placed.

**Example:** Search an int key in a list, sorted in ascending order

```
Input: list = [1, 2, 3, 10, 20], key = 10
Output: 3
Explanation: 10 is found at index 3.
```

**Example:** Search an int key in a list, sorted in decending order

```
Input: list = [100, 50, 30, 10, 2], key = 40 (descending)
Output: -3
Explanation: 40 is not in the list. The first element smaller than 40 is 30 at index 2, so the insertion point is 2 and the result is -(2) - 1 = -3.
```

**Example:** Search in a list of user-defined class objects

```
Note: Before using binarySearch() with a Comparator, the list must be sorted using the same Comparator; otherwise, the result is undefined.
```

### Complexity Analysis

**Time Complexity**

- O(log n) for ArrayList (random access supported)
- For LinkedList, it may degrade to O(n log n) due to sequential access overhead

**Auxiliary Space:** O(1) (no extra data structures used)

<!-- signature:start -->
## Function Signature

```dart
int collectionsBinarySearch(List<int> list, int key, bool descending)
```

> **Note:** list is sorted ascending (descending if descending is true); return an index of key (any one if key repeats), else -(insertionPoint) - 1, where insertionPoint is the index of the first element greater than key when ascending, or smaller than key when descending (list.length if none).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `collectionsBinarySearch([1, 2, 3, 10, 20], 10, false)` → `3`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/java/collections-binarysearch-java-examples/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start searching binary_search_implementations 4
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test searching binary_search_implementations 4`

_No solutions yet._
<!-- results:end -->
