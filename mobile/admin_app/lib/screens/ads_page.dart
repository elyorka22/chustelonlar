import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../api.dart';

class AdsPage extends StatefulWidget {
  const AdsPage({super.key});

  @override
  State<AdsPage> createState() => _AdsPageState();
}

class _AdsPageState extends State<AdsPage> {
  List<dynamic> ads = [];
  String tab = 'PENDING';
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      ads = await apiGet('/api/admin/ads') as List<dynamic>;
      error = null;
    } catch (e) {
      error = e.toString();
    }
    if (mounted) setState(() {});
  }

  List<dynamic> get filtered {
    if (tab == 'ALL') return ads;
    return ads.where((item) => item['status'] == tab).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Kutilmoqda'),
                selected: tab == 'PENDING',
                onSelected: (_) => setState(() => tab = 'PENDING'),
              ),
              ChoiceChip(
                label: const Text('Faol'),
                selected: tab == 'APPROVED',
                onSelected: (_) => setState(() => tab = 'APPROVED'),
              ),
              ChoiceChip(
                label: const Text('Barchasi'),
                selected: tab == 'ALL',
                onSelected: (_) => setState(() => tab = 'ALL'),
              ),
            ],
          ),
        ),
        if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
        Expanded(
          child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final ad = filtered[index] as Map<String, dynamic>;
              final images = ad['images'] as List<dynamic>? ?? [];
              final thumb = images.isEmpty ? '' : images.first['thumbUrl'] as String;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: thumb.isEmpty
                      ? const Icon(Icons.image)
                      : CachedNetworkImage(imageUrl: thumb, width: 56, fit: BoxFit.cover),
                  title: Text(ad['title'] as String),
                  subtitle: Text('${ad['district']} · ${ad['status']}'),
                  trailing: Wrap(
                    children: [
                      if (ad['status'] == 'PENDING')
                        IconButton(
                          icon: const Icon(Icons.check, color: Colors.green),
                          onPressed: () async {
                            await apiPost('/api/admin/ads/${ad['id']}/moderate', {
                              'action': 'approve',
                            });
                            load();
                          },
                        ),
                      if (ad['status'] == 'PENDING')
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.orange),
                          onPressed: () async {
                            await apiPost('/api/admin/ads/${ad['id']}/moderate', {
                              'action': 'reject',
                            });
                            load();
                          },
                        ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await apiDelete('/api/admin/ads/${ad['id']}');
                          load();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
