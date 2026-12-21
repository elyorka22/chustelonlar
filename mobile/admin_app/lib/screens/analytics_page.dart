import 'package:flutter/material.dart';

import '../api.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  Map<String, dynamic>? data;

  @override
  void initState() {
    super.initState();
    apiGet('/api/admin/analytics').then((value) {
      if (mounted) setState(() => data = value as Map<String, dynamic>);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final categories = data!['categoryStats'] as List<dynamic>? ?? [];
    final districts = data!['districtStats'] as List<dynamic>? ?? [];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Kategoriyalar', style: TextStyle(fontWeight: FontWeight.w800)),
        ...categories.map(
          (item) => ListTile(
            title: Text(item['category'] as String),
            trailing: Text('${item['count']}'),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Tumanlar', style: TextStyle(fontWeight: FontWeight.w800)),
        ...districts.map(
          (item) => ListTile(
            title: Text(item['district'] as String),
            trailing: Text('${item['count']} (${item['percentage']}%)'),
          ),
        ),
      ],
    );
  }
}
