# State management: Provider and Cubit (fluttertalk.com post 27)

Verified on Flutter 3.38.7 with provider 6.1.6 and bloc 9.2.2: `flutter analyze` has one info-level lint only, and the tests pass. The provider cart counts taps on the emulator-free widget test, and the Cubit increments its state.

The Cubit snippet needs `import 'package:bloc/bloc.dart';` (added in `lib/counter_cubit.dart`).
