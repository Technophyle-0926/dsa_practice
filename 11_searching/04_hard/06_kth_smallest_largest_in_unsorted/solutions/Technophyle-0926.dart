// 6. K’th Smallest/Largest in Unsorted
// Problem: ../README.md
// Author: Technophyle-0926

import 'dart:math';

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: k is 1-based (k = 1 is the smallest).
int kthSmallestLargestUnsorted(List<int> arr, int k) {
  final target = k - 1;
  final rng = Random();
  int left = 0;
  int right = arr.length - 1;

  while (left <= right) {
    int pivotIdx = left + rng.nextInt(right - left + 1);
    int pivot = arr[pivotIdx];

    arr[pivotIdx] = arr[right];
    arr[right] = pivot;

    int storeIdx = left;
    for (int i = left; i < right; i++) {
      if (arr[i] < pivot) {
        int tmp = arr[storeIdx];
        arr[storeIdx] = arr[i];
        arr[i] = tmp;
        storeIdx++;
      }
    }

    arr[right] = arr[storeIdx];
    arr[storeIdx] = pivot;

    if (storeIdx == target) {
      return arr[storeIdx];
    } else if (storeIdx < target) {
      left = storeIdx + 1;
    } else {
      right = storeIdx - 1;
    }
  }

  return -1;
}

void main() {
  print(kthSmallestLargestUnsorted([7, 10, 4, 3, 20, 15], 3)); // expected: 7
}
