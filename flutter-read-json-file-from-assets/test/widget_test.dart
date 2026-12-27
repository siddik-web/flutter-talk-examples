import 'package:flutter_test/flutter_test.dart';
import 'package:json_assets_app/main.dart';

void main() {
  test('loads the name and age from the asset', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final data = await loadJsonFromAssets('assets/data.json');
    expect(data['name'], 'Siddiqur');
    expect(data['age'], 30);
  });
}
