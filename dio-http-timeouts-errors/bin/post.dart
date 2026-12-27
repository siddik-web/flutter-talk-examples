import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 10),
  ),
);



Future<String> fetchTitle(int id) async {
  try {
    final response = await dio.get<Map<String, dynamic>>('/posts/$id');
    return response.data?['title'] as String? ?? 'Untitled';
  } on DioException catch (e) {
    throw switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout =>
        Exception('The server took too long to respond.'),
      DioExceptionType.connectionError => Exception('Check your connection.'),
      DioExceptionType.badResponse => Exception(
          'Server error ' + (e.response?.statusCode).toString()),
      _ => Exception('Something went wrong.'),
    };
  }
}



void addAuth(String token) {
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      },
    ),
  );
}

Future<void> main_unused() async {
  print(await fetchTitle(1));
  addAuth('test-token');
  print(await fetchTitle(2));
}
