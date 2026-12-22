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
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Color(0xFFF3F4F6)),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _nav(
                  0,
                  Icons.home_outlined,
                  Icons.home,
                  'Bosh sahifa',
                ),
              ),
              Expanded(
                child: _nav(
                  1,
                  Icons.local_offer_outlined,
                  Icons.local_offer,
                  'Chegirmalar',
                ),
              ),
              _createButton(),
              Expanded(
                child: _nav(3, Icons.map_outlined, Icons.map, 'Xarita'),
              ),
              Expanded(
                child: _nav(
                  4,
                  Icons.person_outline,
                  Icons.person,
                  'Profil',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _createButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 2),
      child: Semantics(
        button: true,
        label: "E'lon joylash",
        child: Material(
          color: primaryBlue,
          shape: const CircleBorder(),
          elevation: 3,
          shadowColor: const Color(0x4D2563EB),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateAdScreen()),
              );
            },
            child: const SizedBox(
              width: 48,
              height: 48,
              child: Icon(Icons.add, color: Colors.white, size: 26),
            ),
          ),
        ),
      ),
    );
  }

  Widget _nav(int value, IconData icon, IconData activeIcon, String label) {
    final active = index == value;
    return InkWell(
      onTap: () => setState(() => index = value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              active ? activeIcon : icon,
              size: 24,
              color: active ? primaryBlue : const Color(0xFF9CA3AF),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: active ? primaryBlue : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
