import 'package:flutter/material.dart';
import '../../../controllers/user_controller.dart';
import '../../../data/models/user_model.dart';
import 'user_table.dart';

class UserScreen extends StatefulWidget {
  final UserController? controller;
  final Future<List<UserModel>> Function()? loadUsers;

  const UserScreen({
    super.key,
    this.controller,
    this.loadUsers,
  });

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  late final UserController _controller = widget.controller ?? UserController();
  late Future<List<UserModel>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = _loadUsers();
  }

  Future<List<UserModel>> _loadUsers() {
    return widget.loadUsers?.call() ?? _controller.loadUsers();
  }

  void _retryLoadUsers() {
    setState(() {
      _usersFuture = _loadUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User List')),
      body: FutureBuilder<List<UserModel>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Failed to load users.',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _retryLoadUsers,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final users = snapshot.data ?? const <UserModel>[];

          if (users.isEmpty) {
            return const Center(child: Text('No users found.'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              _retryLoadUsers();
              await _usersFuture;
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: UserTable(users: users),
            ),
          );
        },
      ),
    );
  }
}
