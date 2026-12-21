import 'package:flutter/material.dart';

import '../api.dart';
import '../models.dart';
import '../widgets/ad_card.dart';
import 'ad_detail_screen.dart';

class AdsScreen extends StatefulWidget {
  const AdsScreen({
    super.key,
    this.initialCategory = '',
    this.initialSearch = '',
  });

  final String initialCategory;
  final String initialSearch;

  @override
  State<AdsScreen> createState() => _AdsScreenState();
}

class _AdsScreenState extends State<AdsScreen> {
  late String category;
  late String search;
  String sort = 'newest';
  List<AdItem> ads = [];
  List<CategoryItem> categories = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    category = widget.initialCategory;
    search = widget.initialSearch;
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      categories = await fetchCategories();
      ads = await fetchAds(search: search, category: category, sort: sort);
    } catch (e) {
      error = e.toString();
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E'lonlar")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Qidirish...',
                prefixIcon: Icon(Icons.search),
              ),
              onSubmitted: (value) {
                search = value;
                load();
              },
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _chip('Barchasi', category.isEmpty, () {
                  category = '';
                  load();
                }),
                ...categories.map(
                  (item) => _chip(item.shortLabel, category == item.slug, () {
                    category = item.slug;
                    load();
                  }),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButton<String>(
              value: sort,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'newest', child: Text('Eng yangi')),
                DropdownMenuItem(value: 'popular', child: Text('Mashhur')),
                DropdownMenuItem(value: 'price_asc', child: Text('Arzonroq')),
                DropdownMenuItem(value: 'price_desc', child: Text('Qimmatroq')),
              ],
              onChanged: (value) {
                if (value == null) return;
                sort = value;
                load();
              },
            ),
          ),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : error != null
                    ? Center(child: Text(error!))
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: ads.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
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
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: active,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
