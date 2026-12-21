import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api.dart';
import '../format.dart';
import '../models.dart';
import '../session.dart';
import '../theme.dart';
import 'login_screen.dart';

class AdDetailScreen extends StatefulWidget {
  const AdDetailScreen({super.key, required this.adId});

  final String adId;

  @override
  State<AdDetailScreen> createState() => _AdDetailScreenState();
}

class _AdDetailScreenState extends State<AdDetailScreen> {
  AdItem? ad;
  bool loading = true;
  bool favorited = false;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final data = await fetchAdDetail(widget.adId);
      ad = AdItem.fromJson(data['ad'] as Map<String, dynamic>);
      if (session.isLoggedIn) {
        final fav = await apiGet('/api/ads/${widget.adId}/favorite')
            as Map<String, dynamic>;
        favorited = fav['favorited'] as bool? ?? false;
      }
    } catch (e) {
      error = e.toString();
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<bool> ensureLogin() async {
    if (session.isLoggedIn) return true;
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
    return ok == true;
  }

  Future<void> toggleFavorite() async {
    if (!await ensureLogin()) return;
    final data =
        await apiPost('/api/ads/${widget.adId}/favorite') as Map<String, dynamic>;
    setState(() => favorited = data['favorited'] as bool? ?? false);
  }

  Future<void> callSeller() async {
    if (ad == null) return;
    await apiPost('/api/ads/${widget.adId}/contact');
    await launchUrl(Uri(scheme: 'tel', path: ad!.phone));
  }

  Future<void> openTelegram() async {
    if (ad?.telegram == null) return;
    await launchUrl(Uri.parse('https://t.me/${ad!.telegram}'));
  }

  Future<void> reportAd() async {
    if (!await ensureLogin()) return;
    if (!mounted) return;
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Shikoyat'),
          content: TextField(
            controller: controller,
            maxLines: 3,
            decoration: const InputDecoration(hintText: 'Sababini yozing'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Bekor'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('Yuborish'),
            ),
          ],
        );
      },
    );
    if (reason == null) return;
    try {
      await apiPost('/api/ads/${widget.adId}/report', {'reason': reason});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shikoyat yuborildi')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (ad == null) {
      return Scaffold(body: Center(child: Text(error ?? "E'lon topilmadi")));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("E'lon"),
        actions: [
          IconButton(
            onPressed: toggleFavorite,
            icon: Icon(favorited ? Icons.favorite : Icons.favorite_border),
          ),
          IconButton(onPressed: reportAd, icon: const Icon(Icons.flag_outlined)),
        ],
      ),
      body: ListView(
        children: [
          if (ad!.images.isNotEmpty)
            SizedBox(
              height: 260,
              child: PageView(
                children: ad!.images
                    .map(
                      (image) => CachedNetworkImage(
                        imageUrl: image.fullUrl,
                        fit: BoxFit.cover,
                      ),
                    )
                    .toList(),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatPrice(ad!.price, ad!.priceCurrency, ad!.priceNegotiable),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  ad!.title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text('${ad!.district} · ${ad!.views} ko\'rish'),
                const SizedBox(height: 16),
                Text(ad!.description),
                const SizedBox(height: 16),
                Text('Sotuvchi: ${ad!.sellerName}'),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: callSeller,
                    icon: const Icon(Icons.phone),
                    label: Text(ad!.phone),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                if (ad!.telegram != null) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: openTelegram,
                      icon: const Icon(Icons.send),
                      label: Text('@${ad!.telegram}'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
