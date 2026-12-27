import 'post.dart' as p;

Future<void> main() async {
  p.dio.options.baseUrl = 'https://nonexistent-host.invalid';
  try { await p.fetchTitle(1); } catch (e) { print('unreachable -> $e'); }
  p.dio.options.baseUrl = 'https://jsonplaceholder.typicode.com';
  try { await p.fetchTitle(99999); } catch (e) { print('404 -> $e'); }
}
