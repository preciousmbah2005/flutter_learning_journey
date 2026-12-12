
# Flutter Learning Journey

Introduction to Mobile Application Development, ICT University, Yaoundé.
Lab 2: Dart and your first screens.

**Author:** Mbah Precious Inyee

## What is in this repository

| Task | What I did                                                                              | Where                                       |
| ---- | --------------------------------------------------------------------------------------- | ------------------------------------------- |
| 1    | `price` function with named parameters and a default discount                         | `lib/dart_exercises/task1_price.dart`     |
| 2    | `findTown` returning `String?`, printed safely with `??`                          | `lib/dart_exercises/task2_find_town.dart` |
| 3    | List of prices with `where`, `map` and `fold`                                     | `lib/dart_exercises/task3_list.dart`      |
| 4    | `Product` class (const constructor, getter, `describe()`) and an `async` function | `lib/dart_exercises/task4_product.dart`   |
| 5    | `ProfileCard` widget, seed colour changed                                             | `lib/main.dart`                           |
| 6    | List of three profiles with `ListView.builder` in a `Scaffold` with an `AppBar`   | `lib/main.dart`                           |
| 7    | Overflow created on purpose, then fixed with `Expanded`                               | `docs/` (screenshots)                     |
| 8    | Flutter inspector: size and constraints of a widget                                     | `docs/` (screenshot)                      |
| 9    | Team project: static main screen                                                        | Team repository (link below)                |

## Screenshots

- Task 7, overflow error: `docs/task7_overflow_error.png`
- Task 7, fixed: `docs/task7_fixed.png`
- Task 8, inspector: `docs/task8_inspector.png`

## Task 8: inspector notes

Widget selected: `CircleAvatar` in `ProfileCard`

- Size: `Size(__, __)` (write the value from the inspector)
- Constraints: `BoxConstraints(__)` (write the value from the inspector)

## How to run

```
flutter pub get
flutter run -d chrome
```

To run a Dart exercise on its own:

```
dart run lib/dart_exercises/task1_price.dart
```

## What I learned and what blocked me

I started this lab as a beginner in Dart and Flutter, so most of the time went into understanding why the code worked, not only making it run.

**What I learned.** Named parameters with `{}`, `required` and default values (Task 1). That `String?` can be null and that `??` gives a safe fallback (Task 2). That `where` filters, `map` transforms and `fold` combines a list, and that `=>` is a short way to write a function with one expression (Task 3). How a class has fields, a const constructor, a getter and a method, and how `async`/`await` waits without freezing the app (Task 4). In Flutter, everything is a widget, widgets form a tree, and I built a `ProfileCard` from `Card`, `Padding`, `Row`, `Column` and `Expanded`. Then I showed three of them with `ListView.builder`, where `itemBuilder` is called once per item. I also learned that `Expanded` fixes a `Row` overflow because it gives the text only the remaining width.

**What blocked me.**

- In Task 2 I wrote `findTown({String code})` with braces, but the assignment asked for a normal parameter `findTown(String code)`. Removing the braces fixed it.
- In Task 3 I first put the `print` lines outside `main()`, which Dart does not allow, and I used the multiplier `1.2` instead of `1.1` for 10 percent.
- The `avoid_print` hints in VS Code looked like errors, but they are only style suggestions.
- Chrome showed a blank page at first because the first Flutter web run is slow to start.
- My first attempt to make the card compact with `Align` did not work. The cause was the `Column` taking all the available height. Using a `ListView` in Task 6 made the cards shrink to their content.

I still need to study layout constraints and state in more depth, and I plan to watch the lecture videos to catch up.

## Links

- Repository: `https://github.com/<your-username>/flutter_learning_journey`
- Team repository (Task 9): `<team repository link>`
