# Splash screen tutorial (fluttertalk.com post 354)

Verified on Flutter 3.38.7: `flutter analyze` (infos only), the splash-to-home widget test passes, and the app runs on the Android emulator. The splash shows the logo, then moves to "Home Screen" with "Welcome to the App!".

Two changes from the post:
- `disableNavigation: true` was removed. It stops the splash from ever opening the next screen. It does not disable the back button, as the post's comment said.
- The post uses `AnimatedSplashScreen.withDefaults`, which is in animated_splash_screen 2.0.0. That version needs a newer SDK than Flutter 3.38.7. This project uses 1.2.0, which has the default constructor shown here.
