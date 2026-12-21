import 'package:flutter/material.dart';

import '../api.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  List<dynamic> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    items = await apiGet('/api/admin/reports') as List<dynamic>;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text("Shikoyatlar yo'q"));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index] as Map<String, dynamic>;
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(item['adTitle'] as String? ?? ''),
            subtitle: Text('${item['userName']}: ${item['reason']}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await apiDelete('/api/admin/reports/${item['id']}');
                load();
              },
            ),
          ),
        );
      },
    );
  }
}
