# Curved bottom navigation bar (fluttertalk.com post 326)

Verified on Flutter 3.38.7: `flutter analyze` (infos only), `flutter test` passes, and the app runs on the Android emulator. The bar renders and tapping the list icon changes the page from 0 to 1.

Note: the post's code uses the `material_ui` import. On Flutter 3.38 this resolves to 0.0.1, which re-exports Flutter's Material library, so the screen works either way.
