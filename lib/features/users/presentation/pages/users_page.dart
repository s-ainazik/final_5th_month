import 'package:final_5th_month/features/users/domain/entities/user_entity.dart';
import 'package:final_5th_month/features/users/domain/usecases/get_users_use_case.dart';
import 'package:final_5th_month/features/users/presentation/widgets/user_card.dart';
import 'package:flutter/material.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key, required this.getUsersUseCase});

  final GetUsersUseCase getUsersUseCase;

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  late Future<List<UserEntity>> usersFuture;

  @override
  void initState() {
    super.initState();
    usersFuture = widget.getUsersUseCase();
  }

  Future<void> refreshUsers() async {
    setState(() {
      usersFuture = widget.getUsersUseCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(
    title: const Text('Users'),
  ),
  body: FutureBuilder<List<UserEntity>>(
    future: usersFuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      if (snapshot.hasError) {
        return const Center(
          child: Text('Error'),
        );
      }

      final users = snapshot.data ?? [];

      return ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return UserCard(
            user: users[index],
          );
        },
      );
    },
  ),
);
  }
}
