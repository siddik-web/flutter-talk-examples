# Flutter shared preferences to-do (companion to the fluttertalk.com post)

A to-do list that saves tasks with `SharedPreferencesAsync` so they survive an app restart.

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

The smoke test uses an in-memory preferences store, so it runs without a device.

## Tested with

- Flutter 3.38.7 (stable), Android emulator (Pixel 10 Pro AVD), debug build.

## Screenshots

- `screenshots/01-empty-list.png`: empty list on first launch
- `screenshots/02-task-added.png`: task added
- `screenshots/03-after-relaunch.png`: same task after force-stopping and relaunching the app

## Notes

- The post imports `package:material_ui/material_ui.dart`. That package (0.0.1) only re-exports `package:flutter/material.dart`. Either import works.
