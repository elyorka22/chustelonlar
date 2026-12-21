import 'package:flutter/material.dart';

import '../api.dart';

class ChegirmalarPage extends StatefulWidget {
  const ChegirmalarPage({super.key});

  @override
  State<ChegirmalarPage> createState() => _ChegirmalarPageState();
}

class _ChegirmalarPageState extends State<ChegirmalarPage> {
  List<dynamic> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    items = await apiGet('/api/admin/chegirmalar') as List<dynamic>;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index] as Map<String, dynamic>;
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(item['title'] as String),
            subtitle: Text('${item['businessName']} · ${item['status']}'),
            trailing: item['status'] == 'PENDING'
                ? Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () async {
                          await apiPost(
                            '/api/admin/chegirmalar/${item['id']}/moderate',
                            {'action': 'approve'},
                          );
                          load();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () async {
                          await apiPost(
                            '/api/admin/chegirmalar/${item['id']}/moderate',
                            {'action': 'reject'},
                          );
                          load();
                        },
                      ),
                    ],
                  )
                : Text(item['discountLabel'] as String? ?? ''),
          ),
        );
      },
    );
  }
}
