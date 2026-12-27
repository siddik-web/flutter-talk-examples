# ListView builder tutorial (fluttertalk.com post 342)

Verified on Flutter 3.38.7: `flutter analyze` (infos only), `flutter test` passes, and the app runs on the Android emulator. It loads posts from jsonplaceholder.typicode.com and shows them in a list with no exceptions.

Limit: the post pins `material_ui: ^1.0.0`, which needs Flutter 3.44 or newer. This project uses `material_ui: ^0.0.1` (a re-export of Flutter's Material library) because 3.38.7 cannot resolve 1.x. The screen code is the same either way, but the 1.x path is not tested here.
