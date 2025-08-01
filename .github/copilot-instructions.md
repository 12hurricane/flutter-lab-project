# Copilot Instructions for flutter_application_contact_list

## Project Overview
This is a cross-platform Flutter app for managing a contact list. It supports Android, iOS, web, Windows, macOS, and Linux. The main logic is in `lib/main.dart`.

## Architecture & Key Files
- `lib/main.dart`: Contains all app logic, UI, and data models. No separation into multiple Dart files yet.
- Platform folders (`android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/`): Contain build and platform-specific config, but do not hold business logic.
- `test/widget_test.dart`: Example widget test (default Flutter template).
- `pubspec.yaml`: Declares dependencies (e.g., `intl` for localization).

## Developer Workflows
- **Build/Run:**
  - Use `flutter run` to launch the app on your chosen platform.
  - Use `flutter build <platform>` for production builds (e.g., `flutter build apk`).
- **Testing:**
  - Run all tests with `flutter test`.
- **Debugging:**
  - Use `flutter run --debug` or IDE debugging tools.

## Patterns & Conventions
- **UI:**
  - Uses Material Design (`MaterialApp`, `Scaffold`, `AppBar`, etc.).
  - Theme customization via `_buildAppTheme()` in `main.dart`.
- **Data Model:**
  - `Contact` class with `name`, `phone`, and computed `initials`.
- **Localization:**
  - Uses `intl` package and `Intl.message()` for all user-facing strings.
  - No external ARB files or localization delegates; only English is supported, but code is ready for future i18n.
- **Dialogs & Actions:**
  - Contact add/delete via dialogs (`AlertDialog`).
  - Dismissible list items for swipe-to-delete.
- **Platform Integration:**
  - No custom platform channels or native code integration yet.

## External Dependencies
- `intl`: For string localization (see usage in `main.dart`).

## Example Patterns
- To add a new contact, use the `_addContact()` method pattern in `main.dart`.
- For localizing new strings, wrap with `Intl.message('Your String')`.

## Recommendations for AI Agents
- Keep all new logic in `lib/main.dart` unless refactoring for modularity.
- Follow the existing localization pattern for all user-facing text.
- Use Material Design widgets and theming conventions as shown.
- When adding features, ensure cross-platform compatibility (avoid platform-specific code unless necessary).

---

If any section is unclear or missing, please ask for clarification or provide feedback to improve these instructions.
