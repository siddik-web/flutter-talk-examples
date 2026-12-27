# Flutter web with --wasm (fluttertalk.com post 118)

Verified on Flutter 3.38.7: `flutter build web --wasm` succeeds and produces `main.dart.wasm`. The post's `package:web` interop (`web.window.alert`) and `bool.fromEnvironment('dart.tool.dart2wasm')` check compile in the build. The code is checked by the build only; there is no unit test, because `package:web` cannot load in the VM test runner.

Not verified here:
- `--no-deprecated-js-interop` is rejected by Flutter 3.38.7 ("Could not find an option named"). It needs a newer Flutter SDK.
- The server headers (Cross-Origin-Opener-Policy and Cross-Origin-Embedder-Policy) and the nginx config were not tested on a server.
