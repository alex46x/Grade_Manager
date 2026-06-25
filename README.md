# Student Grade Tracker

A production-quality Flutter application to track student subjects, scores, and compute grades reactively. Built strictly with **Provider** for state management (with zero calls to `setState()`) and manual **Material 3 Light/Dark Themes**.

## Features

- **Reactive State Management**: Complete app state, theme switching, and tab navigation are managed using `Provider`.
- **Form Validation**: Form to add subjects with rigorous name validation (cannot be empty) and mark validation (required, numeric only, 0-100 range).
- **Interactive List**: Swipe-to-delete subjects with interactive `Dismissible` cards, including feedback `SnackBar` with an Undo action.
- **Dynamic Stats Summary**: Calculates total subjects, average marks, overall grade, and passing rates in real-time.
- **Theme Customization**: Beautiful light/dark mode switcher manually styled without using standard `ThemeData.light()` or `ThemeData.dark()`.
- **Responsive Layout**: Clean, elegant Material 3 UI design with custom card styles and input elements.

---

## Folder Structure

The project conforms to the required modular package directory layout:

```
lib/
│
├── main.dart
├── models/
│   └── subject.dart
│
├── providers/
│   ├── subject_provider.dart
│   └── theme_provider.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── add_subject_screen.dart
│   ├── subject_list_screen.dart
│   └── summary_screen.dart
│
├── widgets/
│   ├── subject_card.dart
│   ├── custom_textfield.dart
│   └── empty_state.dart
│
└── theme/
    └── app_theme.dart
```

---

## How to Run

Follow these instructions to run the application on your machine:

1. **Prerequisites**: Ensure you have [Flutter SDK](https://flutter.dev/docs/get-started/install) (latest stable) installed.
2. **Clone/Navigate**: Navigate to the project root directory.
3. **Get Dependencies**:
   ```bash
   flutter pub get
   ```
4. **Run Application**:
   ```bash
   flutter run
   ```

---

## Dependencies

- **Flutter SDK**: `sdk: flutter`
- **provider**: `^6.1.2` for state management

---

## Assignment Requirements Completed

All project features strictly satisfy the assignment requirements:
1. **Subject Model**: Created with private `_mark` field, `mark` getter, and dynamic `grade` getter based on score ranges (A >= 80, B >= 65, C >= 50, F < 50).
2. **List Functions**: Utilized `.map()` for average computation and `.where()` for filtering passing grades inside the provider.
3. **Bottom Navigation**: Implemented exactly three tabs (Add Subject, Subject List, Summary) using a reactive `BottomNavigationBar`.
4. **Validation Forms**: Form fields are fully validated on submission and clear automatically upon success.
5. **Interactive List**: Rendered inside `ListView.builder` using custom `Card` widgets and wrapped in `Dismissible` for swipe-to-delete.
6. **Live Summary**: Tracks overall grades and average statistics in real-time.
7. **No setState()**: State modifications are managed using Provider.
8. **Theme Configurations**: Handcrafted, custom Material 3 Light/Dark theme styling utilizing theme-token colors.
9. **Theme Mode Switcher**: Toggles themes in real-time at runtime via an AppBar icon.

---

## Git Commit History Suggestions

We suggest structuring your codebase commits as follows:

1. `feat: create subject model`
2. `feat: implement provider`
3. `feat: add subject form`
4. `feat: implement subject list`
5. `feat: add summary page`
6. `feat: implement theme switching`
7. `fix: improve validation`
8. `docs: add README`
