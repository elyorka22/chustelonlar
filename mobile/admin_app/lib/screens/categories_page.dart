import 'package:flutter/material.dart';

import '../api.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List<dynamic> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    items = await apiGet('/api/admin/categories') as List<dynamic>;
    if (mounted) setState(() {});
  }

  Future<void> addCategory() async {
    final slug = TextEditingController();
    final label = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Yangi kategoriya'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: slug, decoration: const InputDecoration(hintText: 'SLUG')),
              TextField(controller: label, decoration: const InputDecoration(hintText: 'Nomi')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Bekor')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Saqlash')),
          ],
        );
      },
    );
    if (ok != true) return;
    await apiPost('/api/admin/categories', {
      'slug': slug.text,
      'label': label.text,
      'shortLabel': label.text,
    });
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: addCategory,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index] as Map<String, dynamic>;
          return SwitchListTile(
            title: Text('${item['emoji']} ${item['label']}'),
            subtitle: Text('${item['slug']} · ${item['pricingType']}'),
            value: item['isActive'] as bool? ?? true,
            onChanged: (value) async {
              await apiPatch('/api/admin/categories/${item['slug']}', {
                'isActive': value,
              });
              load();
            },
          );
        },
      ),
    );
  }
}
