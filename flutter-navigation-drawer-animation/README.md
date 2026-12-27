# Navigation drawer animation (fluttertalk.com post 343)

Verified on Flutter 3.38.7: `flutter analyze` (infos only), `flutter test` passes, and the app runs on the Android emulator. The menu icon opens the zoom drawer.

Notes:
- The post's pubspec has `"<latest_release>"` as a placeholder. This project pins `flutter_zoom_drawer: ^3.2.0`.
- flutter_zoom_drawer 3.x removed `backgroundColor` from `ZoomDrawer`. This project uses `drawerShadowsBackgroundColor`.
- One debug-mode exception (a NaN constraint) appeared once at startup. It did not recur when the drawer opened.
