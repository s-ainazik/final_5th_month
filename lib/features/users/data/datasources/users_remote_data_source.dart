import 'package:dio/dio.dart';
import 'package:final_5th_month/features/users/data/models/user_model.dart';

class UsersRemoteDataSource {
  const UsersRemoteDataSource({required this.dio});

  final Dio dio;

  Future<List<UserModel>> getUsers() async {
  final response = await dio.get(
    'https://jsonplaceholder.typicode.com/users',
  );

  List<UserModel> users = [];

  for (var item in response.data) {
    users.add(UserModel.fromJson(item));
  }

  return users;
}
}
