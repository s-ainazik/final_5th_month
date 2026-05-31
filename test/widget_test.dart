import 'package:final_5th_month/features/users/domain/entities/user_entity.dart';
import 'package:final_5th_month/features/users/domain/repositories/user_repository.dart';
import 'package:final_5th_month/features/users/domain/usecases/get_users_use_case.dart';
import 'package:final_5th_month/features/users/presentation/pages/users_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeUserRepository implements UserRepository {
  @override
  Future<List<UserEntity>> getUsers() async {
    return const [
      UserEntity(
        id: 1,
        name: 'Leanne Graham',
        username: 'Bret',
        email: 'leanne@test.com',
        phone: '123',
        website: 'test.com',
        city: 'Gwenborough',
        street: 'Kulas Light',
        companyName: 'Romaguera-Crona', avatarUrl: '',
      ),
    ];
  }
}

void main() {
  testWidgets('Users page opens', (tester) async {
    final getUsersUseCase = GetUsersUseCase(repository: FakeUserRepository());

    await tester.pumpWidget(
      MaterialApp(home: UsersPage(getUsersUseCase: getUsersUseCase)),
    );

    expect(find.text('Social users'), findsOneWidget);
  });
}
