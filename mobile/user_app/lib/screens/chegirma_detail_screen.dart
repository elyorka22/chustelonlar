import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api.dart';
import '../format.dart';
import '../models.dart';
import '../theme.dart';

class ChegirmaDetailScreen extends StatefulWidget {
  const ChegirmaDetailScreen({super.key, required this.id});

  final String id;

  @override
  State<ChegirmaDetailScreen> createState() => _ChegirmaDetailScreenState();
}

class _ChegirmaDetailScreenState extends State<ChegirmaDetailScreen> {
  ChegirmaItem? item;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final value = await fetchChegirma(widget.id);
      if (mounted) setState(() => item = value);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (item == null) {
      return Scaffold(
        body: Center(child: Text(error ?? 'Yuklanmoqda...')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(item!.discountLabel)),
      body: ListView(
        children: [
          CachedNetworkImage(imageUrl: item!.imageUrl, height: 220, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item!.title,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(item!.businessName),
                Text('${item!.district} · ${item!.address ?? ''}'),
                Text('Amal qiladi: ${formatDate(item!.validUntil)}'),
                const SizedBox(height: 12),
                Text(item!.description),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => launchUrl(Uri(scheme: 'tel', path: item!.phone)),
                    icon: const Icon(Icons.phone),
                    label: Text(item!.phone),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
