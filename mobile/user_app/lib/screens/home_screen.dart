import 'package:flutter/material.dart';

import '../api.dart';
import '../config.dart';
import '../models.dart';
import '../widgets/ad_card.dart';
import '../widgets/category_card.dart';
import 'ad_detail_screen.dart';
import 'ads_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryItem> categories = [];
  List<AdItem> ads = [];
  bool loading = true;
  String? error;
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final loadedCategories = await fetchCategories();
      final loadedAds = await fetchAds();
      setState(() {
        categories = loadedCategories;
        ads = loadedAds;
      });
    } catch (e) {
      setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  void openAds({String category = '', String search = ''}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdsScreen(initialCategory: category, initialSearch: search),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: load,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            children: [
              if (demoMode)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    "Demo rejim: API shart emas. Dizaynni ko'rish uchun namuna e'lonlar.",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              TextField(
                controller: searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: (value) => openAds(search: value),
                decoration: const InputDecoration(
                  hintText: "E'lon qidirish...",
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 16),
              if (loading) const Center(child: CircularProgressIndicator()),
              if (error != null)
                Text(error!, style: const TextStyle(color: Colors.red)),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.95,
                children: [
                  ...categories.map(
                    (category) => CategoryCard(
                      label: category.label,
                      subtitle: category.shortLabel,
                      emoji: category.emoji,
                      onTap: () => openAds(category: category.slug),
                    ),
                  ),
                  CategoryCard(
                    label: 'Barchasi',
                    subtitle: "Ko'rish",
                    emoji: '🗂️',
                    onTap: () => openAds(),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Yangi e'lonlar",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  TextButton(
                    onPressed: () => openAds(),
                    child: const Text('Barchasi →'),
                  ),
                ],
              ),
              if (!loading && ads.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text("Hozircha e'lonlar yo'q")),
                ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: ads.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) {
                  final ad = ads[index];
                  return AdCard(
                    ad: ad,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdDetailScreen(adId: ad.id),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
