import 'package:flutter/material.dart';

import '../api.dart';
import '../config.dart';
import '../format.dart';
import '../models.dart';
import '../session.dart';
import '../theme.dart';
import 'ad_detail_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.onChanged});

  final VoidCallback onChanged;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<AdItem> myAds = [];
  List<AdItem> favorites = [];
  bool loading = false;
  final apiController = TextEditingController(text: apiBaseUrl());

  @override
  void initState() {
    super.initState();
    if (session.isLoggedIn) load();
  }

  Future<void> load() async {
    setState(() => loading = true);
    try {
      final adsJson = await apiGet('/api/me/ads') as List<dynamic>;
      myAds = adsJson
          .map((item) => AdItem.fromJson(item as Map<String, dynamic>))
          .toList();
      final favJson = await apiGet('/api/me/favorites') as List<dynamic>;
      favorites = favJson
          .map((item) => AdItem.fromJson(item as Map<String, dynamic>))
          .toList();
      final me = await apiGet('/api/auth/me') as Map<String, dynamic>;
      session.user = UserProfile.fromJson(me['user'] as Map<String, dynamic>);
    } catch (_) {}
    if (mounted) setState(() => loading = false);
  }

  Future<void> openLogin() async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
    if (ok == true) {
      widget.onChanged();
      load();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!session.isLoggedIn) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profil')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: apiController,
                decoration: const InputDecoration(
                  hintText: "API URL ixtiyoriy. Bo'sh qoldiring — demo rejim",
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await saveApiBaseUrl(apiController.text);
                  await openLogin();
                },
                child: const Text('Kirish'),
              ),
            ],
          ),
        ),
      );
    }

    final user = session.user!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          IconButton(
            onPressed: () async {
              await apiPost('/api/auth/logout');
              await session.clear();
              widget.onChanged();
              setState(() {});
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  user.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                Text(user.email),
                Text('Rol: ${user.role}'),
                const SizedBox(height: 12),
                TextField(
                  controller: apiController,
                  decoration: const InputDecoration(
                    hintText: "API URL ixtiyoriy. Bo'sh = demo rejim",
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    await saveApiBaseUrl(apiController.text);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('API URL saqlandi')),
                      );
                    }
                  },
                  child: const Text('API URL saqlash'),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Monetka: ${user.coinBalance}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                    ),
                  ),
                ),
                if (user.role == 'USER')
                  TextButton(
                    onPressed: () async {
                      await apiPost('/api/me/business');
                      await load();
                      widget.onChanged();
                    },
                    child: const Text("Biznes akkauntga o'tish"),
                  ),
                const SizedBox(height: 16),
                const Text(
                  "Mening e'lonlarim",
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                ...myAds.map(
                  (ad) => ListTile(
                    title: Text(ad.title),
                    subtitle: Text(
                      '${adStatusLabels[ad.status] ?? ad.status} · ${formatPrice(ad.price, ad.priceCurrency, ad.priceNegotiable)}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdDetailScreen(adId: ad.id),
                        ),
                      );
                    },
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'sold') {
                          await apiPatch('/api/me/ads/${ad.id}', {'status': 'SOLD'});
                        } else if (value == 'pause') {
                          await apiPatch(
                            '/api/me/ads/${ad.id}',
                            {'isPaused': !ad.isPaused},
                          );
                        } else if (value == 'top') {
                          await apiPost('/api/ads/${ad.id}/promote', {'type': 'TOP'});
                        } else if (value == 'delete') {
                          await apiDelete('/api/me/ads/${ad.id}');
                        }
                        load();
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'sold', child: Text('Sotildi')),
                        PopupMenuItem(value: 'pause', child: Text('Pauza')),
                        PopupMenuItem(value: 'top', child: Text('TOP qilish')),
                        PopupMenuItem(value: 'delete', child: Text("O'chirish")),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Saqlangan',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                ...favorites.map(
                  (ad) => ListTile(
                    title: Text(ad.title),
                    subtitle: Text(ad.district),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdDetailScreen(adId: ad.id),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
