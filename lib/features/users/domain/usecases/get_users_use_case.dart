import 'package:final_5th_month/features/users/domain/entities/user_entity.dart';
import 'package:final_5th_month/features/users/domain/repositories/user_repository.dart';

class GetUsersUseCase {
  const GetUsersUseCase({required this.repository});

  final UserRepository repository;

  Future<List<UserEntity>> call() {
    return repository.getUsers();
  }
}
