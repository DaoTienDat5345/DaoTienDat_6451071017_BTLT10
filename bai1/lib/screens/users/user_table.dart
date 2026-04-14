import 'package:flutter/material.dart';
import '../../../data/models/user_model.dart';

class UserTable extends StatelessWidget {
  final List<UserModel> users;

  const UserTable({
    super.key,
    required this.users,
  });

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return const Center(
        child: Text('No users found.'),
      );
    }

    return ListView.separated(
      itemCount: users.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final user = users[index];

        return ListTile(
          leading: CircleAvatar(
            child: Text(
              user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
            ),
          ),
          title: Text(user.name),
          subtitle: Text(user.email),
          trailing: Text(
            user.id ?? '',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        );
      },
    );
  }
}
