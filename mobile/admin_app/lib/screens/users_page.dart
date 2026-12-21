import 'package:flutter/material.dart';

import '../api.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  List<dynamic> users = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    users = await apiGet('/api/admin/users') as List<dynamic>;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index] as Map<String, dynamic>;
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(user['name'] as String? ?? ''),
            subtitle: Text('${user['email']} · ${user['role']} · ${user['coinBalance']} monetka'),
            trailing: PopupMenuButton<String>(
              onSelected: (value) async {
                if (value == 'coins') {
                  await apiPost('/api/admin/users/${user['id']}/coins', {
                    'amount': 10,
                  });
                } else {
                  await apiPatch('/api/admin/users/${user['id']}', {'role': value});
                }
                load();
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'USER', child: Text('USER')),
                PopupMenuItem(value: 'BUSINESS', child: Text('BUSINESS')),
                PopupMenuItem(value: 'MODERATOR', child: Text('MODERATOR')),
                PopupMenuItem(value: 'ADMIN', child: Text('ADMIN')),
                PopupMenuItem(value: 'BANNED', child: Text('BANNED')),
                PopupMenuItem(value: 'coins', child: Text('+10 monetka')),
              ],
            ),
          ),
        );
      },
    );
  }
}
