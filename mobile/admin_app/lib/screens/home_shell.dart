import 'package:flutter/material.dart';

import '../api.dart';
import '../config.dart';
import '../session.dart';
import 'ads_page.dart';
import 'analytics_page.dart';
import 'categories_page.dart';
import 'chegirmalar_page.dart';
import 'dashboard_page.dart';
import 'monetization_page.dart';
import 'reports_page.dart';
import 'users_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  String page = 'dashboard';

  @override
  Widget build(BuildContext context) {
    final isAdmin = adminSession.isAdmin;
    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? 'Admin panel' : 'Moderator panel'),
        actions: [
          IconButton(
            onPressed: () async {
              try {
                await apiPost('/api/auth/logout');
              } catch (_) {}
              await adminSession.clear();
              widget.onLogout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF2563EB)),
              child: Text(
                adminSession.user?['name']?.toString() ?? 'Admin',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            _item('dashboard', 'Dashboard', Icons.dashboard),
            _item('ads', "E'lonlar", Icons.list_alt),
            _item('chegirmalar', 'Chegirmalar', Icons.percent),
            _item('reports', 'Shikoyatlar', Icons.flag),
            if (isAdmin) _item('categories', 'Kategoriyalar', Icons.category),
            if (isAdmin) _item('users', 'Foydalanuvchilar', Icons.people),
            if (isAdmin) _item('analytics', 'Statistika', Icons.bar_chart),
            if (isAdmin) _item('monetization', 'Monetka', Icons.monetization_on),
          ],
        ),
      ),
      body: Column(
        children: [
          if (demoMode)
            Container(
              width: double.infinity,
              color: const Color(0xFFEFF6FF),
              padding: const EdgeInsets.all(10),
              child: const Text(
                "Demo rejim: API shart emas. Namuna ma'lumotlar bilan dizayn.",
                textAlign: TextAlign.center,
              ),
            ),
          Expanded(child: _body()),
        ],
      ),
    );
  }

  Widget _item(String id, String label, IconData icon) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: page == id,
      onTap: () {
        setState(() => page = id);
        Navigator.pop(context);
      },
    );
  }

  Widget _body() {
    switch (page) {
      case 'ads':
        return const AdsPage();
      case 'chegirmalar':
        return const ChegirmalarPage();
      case 'reports':
        return const ReportsPage();
      case 'categories':
        return const CategoriesPage();
      case 'users':
        return const UsersPage();
      case 'analytics':
        return const AnalyticsPage();
      case 'monetization':
        return const MonetizationPage();
      default:
        return DashboardPage(onOpen: (id) => setState(() => page = id));
    }
  }
}
