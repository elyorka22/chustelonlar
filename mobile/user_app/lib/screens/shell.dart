import 'package:flutter/material.dart';

import '../theme.dart';
import 'chegirmalar_screen.dart';
import 'create_ad_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const ChegirmalarScreen(),
      const SizedBox.shrink(),
      const MapScreen(),
      ProfileScreen(onChanged: () => setState(() {})),
    ];

    return Scaffold(
      body: pages[index],
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryBlue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateAdScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _nav(0, Icons.home, 'Bosh sahifa'),
              _nav(1, Icons.local_offer, 'Chegirmalar'),
              const SizedBox(width: 40),
              _nav(3, Icons.map, 'Xarita'),
              _nav(4, Icons.person, 'Profil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _nav(int value, IconData icon, String label) {
    final active = index == value;
    return InkWell(
      onTap: () => setState(() => index = value),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? primaryBlue : Colors.grey),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: active ? primaryBlue : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
