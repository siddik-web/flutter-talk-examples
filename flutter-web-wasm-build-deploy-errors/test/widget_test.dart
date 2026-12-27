import 'package:flutter_test/flutter_test.dart';
import 'package:wasm_web_demo/main.dart';

void main() {
  test('wasm flag is false under the test VM', () {
    expect(isRunningWithWasm, isFalse);
  });
}
