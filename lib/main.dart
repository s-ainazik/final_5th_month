import 'package:dio/dio.dart';
import 'package:final_5th_month/features/users/data/datasources/users_remote_data_source.dart';
import 'package:final_5th_month/features/users/data/repositories/user_repository_impl.dart';
import 'package:final_5th_month/features/users/domain/usecases/get_users_use_case.dart';
import 'package:final_5th_month/features/users/presentation/pages/users_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = Dio();
    final dataSource = UsersRemoteDataSource(dio: dio);
    final repository = UserRepositoryImpl(dataSource: dataSource);
    final getUsersUseCase = GetUsersUseCase(repository: repository);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Users',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF1F4F8),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F80ED)),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1D2530),
        ),
      ),
      home: UsersPage(getUsersUseCase: getUsersUseCase),
    );
  }
}
