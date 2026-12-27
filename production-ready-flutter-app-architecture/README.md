# Production-ready architecture (fluttertalk.com post 367)

Verified on Flutter 3.38.7 with the packages the code resolves to here (bloc 9, flutter_bloc 9, get_it 9, http 1.x, mocktail): `flutter analyze` is clean, both tests pass, and the app runs on the Android emulator, showing "Hello Leanne Graham" from jsonplaceholder.typicode.com.

Changes from the post:
- The BLoC uses `on<LoadUser>` instead of `mapEventToState`. `mapEventToState` was removed in bloc 8.
- The data source uses `package:http` instead of `dart:io`'s `HttpClient`, which has no `get` method or `response.data`.
- The entity's `==` and `hashCode` are written out instead of a placeholder comment.
- The test uses `mocktail` (`when`/`verify` with `any()`), which the post's test code needs but does not name.
