import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/domain/entities/user.dart';
import 'package:user_app/domain/repositories/user_repository.dart';
import 'package:user_app/domain/usecases/get_user.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late UserRepository repository;
  late GetUser getUser;

  setUp(() {
    repository = MockUserRepository();
    getUser = GetUser(repository);
  });

  test('should get user from repository', () async {
    final user = const User(id: '123', name: 'Siddiqur');
    when(() => repository.getUserById(any())).thenAnswer((_) async => user);

    final result = await getUser.execute('123');

    expect(result, user);
    verify(() => repository.getUserById('123')).called(1);
  });
}
