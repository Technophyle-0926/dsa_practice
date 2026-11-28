# 5. Itinerary from a given list of tickets

**Category:** Hashing → Medium

## Problem

Given a list of tickets, find the itinerary in order using the given list.

**Note:** It may be assumed that the input list of tickets is not cyclic and there is one ticket from every city except the final destination.

**Examples:**

```
Input: "Chennai" -> "Bangalore"
            "Bombay" -> "Delhi"
             "Goa"    -> "Chennai"
             "Delhi"  -> "Goa"
Output: Bombay->Delhi, Delhi->Goa, Goa->Chennai, Chennai->Bangalore
```

```
Input: "New York" -> "Chicago"
            "Denver" -> "San Francisco"
            "Chicago" -> "Denver"
            "San Francisco" -> "Los Angeles"
Output: New York -> Chicago, Chicago -> Denver, Denver -> San Francisco, San Francisco -> Los Angeles
```

<!-- signature:start -->
## Function Signature

```dart
List<List<String>> findItinerary(List<List<String>> tickets)
```

> **Note:** tickets[i] = [from, to]; return the tickets in travel order. Every city name is distinct and the tickets form one path (at least one ticket).

Your solution must define this function with the same name and parameters; the leaderboard calls it.

**Example:** `findItinerary([["Chennai", "Bangalore"], ["Bombay", "Delhi"], ["Goa", "Chennai"], ["Delhi", "Goa"]])` → `[["Bombay", "Delhi"], ["Delhi", "Goa"], ["Goa", "Chennai"], ["Chennai", "Bangalore"]]`
<!-- signature:end -->

## Links

- 📖 Article: https://www.geeksforgeeks.org/dsa/find-itinerary-from-a-given-list-of-tickets/

## Solutions

Write your solution in `solutions/<your-github-username>.dart`. Create it with:

```sh
./dsa start hashing medium 5
```

See the [solutions/](solutions/) folder for everyone's solutions.

<!-- results:start -->
## Leaderboard

Test it on your computer first: `./dsa test hashing medium 5`

_No solutions yet._
<!-- results:end -->
