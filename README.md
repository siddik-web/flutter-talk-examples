# Flutter Talk examples

Runnable code for the tutorials on [fluttertalk.com](https://fluttertalk.com).
Each folder is a standalone Flutter project tested on Flutter 3.38.7.

| Post | Folder | Post link |
|---|---|---|
| Build Your First Flutter App: A Simple To-Do List | `first-flutter-app-todo-list/` | https://fluttertalk.com/first-flutter-app-todo-list/ |
| How to Persist Todo App Data in Flutter Using Shared Preferences | `flutter-shared-preferences/` | https://fluttertalk.com/flutter-shared-preferences/ |
| Building a Flutter AI App with Ollama | `flutter-ai-app-with-ollama/` | https://fluttertalk.com/flutter-ai-app-with-ollama/ |
| Flutter Firebase Authentication Tutorial | `flutter-firebase-authentication/` | https://fluttertalk.com/flutter-firebase-authentication/ |
| Flutter Firebase CRUD Tutorial | `flutter-firebase-crud-tutorial/` | https://fluttertalk.com/flutter-firebase-crud-tutorial/ |
| Flutter Firebase Push Notification: Ultimate Guide | `flutter-firebase-push-notification-tutorial/` | https://fluttertalk.com/flutter-firebase-push-notification-tutorial/ |
| How to Integrate Stripe Payment Gateway in Flutter | `how-to-integrate-stripe-payment-gateway-in-flutter/` | https://fluttertalk.com/how-to-integrate-stripe-payment-gateway-in-flutter/ |

## Emulator-only setup

Firebase projects here use demo IDs (`demo-*`) and the local emulators. No real
Firebase or Stripe keys are in this repo. Demo config files are tracked on purpose.

- Auth and Realtime Database emulators run on `10.0.2.2` (Android emulator alias for the host).
- Debug builds allow cleartext HTTP to `10.0.2.2` (`android/app/src/debug/AndroidManifest.xml`).
- Stripe: put your own test keys in `.env` (`STRIPE_SECRET_KEY`, `STRIPE_PUBLISHABLE_KEY`).
  Copy the secret into `functions/.secret.local` for the Functions emulator. Both files are gitignored.
  Then start `firebase emulators:start --only auth,functions` and run `bash tool/run_emulator.sh`.

Do not commit real `google-services.json` or `firebase_options.dart` files.
