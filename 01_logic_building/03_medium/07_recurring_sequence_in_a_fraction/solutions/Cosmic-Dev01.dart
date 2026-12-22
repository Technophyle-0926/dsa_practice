// 7. Recurring Sequence in a Fraction
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Return the recurring digits of the fractional part, or "" if there is no recurring sequence.
String recurringSequence(int numerator, int denominator) {
  if (denominator == 0) {
    throw ArgumentError('Denominator cannot be zero.');
  }

  final int numAbs = numerator.abs();
  final int denAbs = denominator.abs();

  int remainder = numAbs % denAbs;
  if (remainder == 0) {
    return '';
  }

  final Map<int, int> remainderToIndex = <int, int>{};
  final StringBuffer fractionalDigits = StringBuffer();

  while (remainder != 0) {
    if (remainderToIndex.containsKey(remainder)) {
      final int startIndex = remainderToIndex[remainder]!;
      return fractionalDigits.toString().substring(startIndex);
    }

    remainderToIndex[remainder] = fractionalDigits.length;
    remainder *= 10;
    final int digit = remainder ~/ denAbs;
    fractionalDigits.write(digit);
    remainder %= denAbs;
  }

  return '';
}
void main() {
  print(recurringSequence(8, 3)); // expected: "6"
}
