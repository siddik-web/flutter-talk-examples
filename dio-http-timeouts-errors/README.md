# Dio: timeouts and error handling (fluttertalk.com post 31)

Verified with the Dart SDK (dio 5.x): `dart analyze` is clean. `bin/post.dart` holds the post's Dio code. It fetches a post title from jsonplaceholder.typicode.com and adds the auth header. `bin/errors.dart` checks the error paths: an unreachable host gives "Check your connection.", and a 404 gives "Server error 404".
