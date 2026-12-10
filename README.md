# Inkleaf 🌿

A calm, colourful notebook for Android and iOS, built with Flutter and clean architecture.

Inkleaf covers the feature set of popular notepad and sticky-note apps, with its own identity:
warm paper backgrounds, a serif "bookish" title face (Fraunces), botanical note colours, and an
ink-dark floating navigation pill.

## Features

| Area | What you get |
|---|---|
| **Notes** | Rich text (bold, italic, underline, font size, text and highlight colour, headings, lists, quotes, alignment), auto-saved when you leave |
| **Checklists** | Tick items, a "Completed" section, a progress bar on the card, Enter adds the next item |
| **Folders** | Unlimited nested folders with colours. Deleting a folder moves its contents up one level |
| **Colours** | 9 note colours with light and dark variants, plus 5 app accent themes |
| **Reminders** | Later today, tomorrow, next week, or a custom date and time (local notifications, survive reboot) |
| **Lock** | 4-digit PIN (stored as a salted SHA-256 hash) and fingerprint/Face ID. Lock single notes, whole folders (with everything inside), or the whole app on launch |
| **Attachments** | Photos (gallery or camera), audio files, any file, and full-screen image viewer |
| **Sketch** | Drawing board with 7 inks, brush size, eraser, undo/redo. Saved as an image in the note |
| **Calendar** | Month, 2-week or week view. Notes show on the day they were written and the day they're due. "Plan" creates a note with a 9 AM reminder |
| **Search & sort** | Live search (locked notes match on title only). Sort by last edited, created, title or colour. Grid (masonry) or list view |
| **Pin, Trash** | Pin to top. Trash with undo, restore and empty |
| **Export & share** | Share as text and images, export to PDF, full JSON backup and restore |
| **Themes** | Light, dark or follow the system |

## Getting started

Requirements: **Flutter 3.29 or newer** (Dart 3.5+), Android Studio or Xcode.

```bash
cd inkleaf
./setup.sh        # flutter create + platform patches + pub get
flutter run
```

`setup.sh` runs `flutter create` to generate the `android/` and `ios/` folders and keeps the existing
`lib/` and `test/`. It then runs `tool/configure_platforms.py`, which adds:

- **Android:** notification, exact-alarm, boot and biometric permissions, the notification receivers,
  `FlutterFragmentActivity` (required by `local_auth`), core-library desugaring and `compileSdk ≥ 35`
  (both required by `flutter_local_notifications`).
- **iOS:** camera, photo library and Face ID usage descriptions.

The script is safe to run again. Run the tests with `flutter test`.

## Architecture

The app follows clean architecture, organised **feature-first**. Each feature has three layers, and
dependencies point inward only:

```
presentation  ──▶  domain  ◀──  data
(widgets, cubits)  (entities, use cases,   (models, SQLite data sources,
                    repository interfaces)  repository implementations)
```

- **Domain** is pure Dart. It has no Flutter, SQLite or plugin imports, so it can be unit-tested in isolation.
- **Use cases** return `Result<T>` (`Ok` / `Err`), so the UI never has to catch exceptions.
- **Ports:** the domain declares `ReminderScheduler`, and `core/services/notification_service.dart`
  implements it. Reminders are scheduled inside the `SaveNote` use case, not in the UI.
- **State management** uses `flutter_bloc` Cubits. **DI** uses `get_it`, wired up in one place:
  `core/di/injection.dart`.
- **Storage** is SQLite (`sqflite`) for notes and folders, and `shared_preferences` for settings and the PIN hash.
  Attachments are copied into the app's private folder.

```
lib/
├── main.dart, app.dart
├── core/
│   ├── database/        app_database.dart (schema)
│   ├── di/              injection.dart
│   ├── error/, utils/   Failure, Result, ids, dates
│   ├── services/        notifications, file storage, PDF export
│   ├── theme/           palette + theme
│   └── widgets/         shared UI pieces
└── features/
    ├── notes/           domain · data · presentation (editor, sketch, trash, cards)
    ├── folders/         domain · data · presentation (nested folders)
    ├── security/        PIN + biometrics, lock gates
    ├── settings/        theme, accent, layout, sort, privacy
    ├── backup/          JSON export / import
    ├── search/          debounced search cubit + page
    ├── calendar/        agenda view
    └── home/            shell, floating nav, notes tab
```

## Make it yours

- **Name and colours:** `core/theme/app_palette.dart` holds every colour (accents, note colours, folder colours).
  `AppTheme.serif` sets the title font.
- **App icon:** add [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) with your artwork.
- **Package id:** change `--org app.inkleaf` in `setup.sh` before the first run.

## Notes and limitations

- **Backups** contain all text, checklists, folders and settings. Attachment files aren't included
  (only their paths), so photos won't come across to a new phone.
- **Not included yet:** cloud sync, a home-screen widget (use the
  [`home_widget`](https://pub.dev/packages/home_widget) package plus native widget layouts), and
  in-app audio recording (audio files can be attached).
- PDF export uses the built-in Helvetica font. For non-Latin scripts, load a TTF with `pw.Font.ttf`
  in `export_service.dart`.
