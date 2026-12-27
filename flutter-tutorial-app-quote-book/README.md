# Quote Book (fluttertalk.com post 358)

Verified on Flutter 3.38.7: `dart analyze` (infos only), `flutter test`, debug APK build, and the Android emulator (quote shows, favourite toggles).

Note: the post imports `package:material_ui/material_ui.dart`. On Flutter 3.38, pub resolves that to 0.0.1, which only re-exports Flutter's Material library, so this project uses `package:flutter/material.dart` to run on 3.38. On Flutter 3.50+, `material_ui` is the standalone library that Flutter recommends.
