import 'package:flutter/material.dart';

import '../api.dart';
import '../session.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.onOpen});

  final void Function(String page) onOpen;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Map<String, dynamic>? data;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      data = await apiGet('/api/admin/analytics') as Map<String, dynamic>;
    } catch (e) {
      error = e.toString();
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return Center(child: Text(error ?? 'Yuklanmoqda...'));
    }
    final cards = [
      ['Foydalanuvchilar', data!['totalUsers']],
      ["Jami e'lonlar", data!['totalAds']],
      ['Kutilmoqda', data!['pendingAds']],
      ['Tasdiqlangan', data!['approvedAds']],
      ['Rad etilgan', data!['rejectedAds']],
      ["Ko'rishlar", data!['totalViews']],
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Xush kelibsiz, ${adminSession.user?['name'] ?? ''} 👋',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.6,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: cards
              .map(
                (card) => Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${card[0]}', style: const TextStyle(color: Colors.grey)),
                      const Spacer(),
                      Text(
                        '${card[1]}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        ListTile(
          title: const Text('Moderatsiya'),
          trailing: Text('${data!['pendingAds']}'),
          onTap: () => widget.onOpen('ads'),
        ),
        ListTile(
          title: const Text('Chegirmalar'),
          trailing: Text('${data!['pendingChegirmalar']}'),
          onTap: () => widget.onOpen('chegirmalar'),
        ),
        ListTile(
          title: const Text('Shikoyatlar'),
          trailing: Text('${data!['reportsCount']}'),
          onTap: () => widget.onOpen('reports'),
        ),
      ],
    );
  }
}
