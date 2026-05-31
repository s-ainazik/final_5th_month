import 'package:final_5th_month/features/users/data/datasources/users_remote_data_source.dart';
import 'package:final_5th_month/features/users/domain/entities/user_entity.dart';
import 'package:final_5th_month/features/users/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl({required this.dataSource});

  final UsersRemoteDataSource dataSource;

  @override
  Future<List<UserEntity>> getUsers() {
    return dataSource.getUsers();
  }
}
