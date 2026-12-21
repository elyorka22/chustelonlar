import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../api.dart';
import '../config.dart';
import '../models.dart';
import '../session.dart';
import '../theme.dart';
import 'login_screen.dart';

class CreateAdScreen extends StatefulWidget {
  const CreateAdScreen({super.key});

  @override
  State<CreateAdScreen> createState() => _CreateAdScreenState();
}

class _CreateAdScreenState extends State<CreateAdScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final phoneController = TextEditingController();
  final telegramController = TextEditingController();
  List<CategoryItem> categories = [];
  String category = '';
  String district = 'Markaz';
  bool negotiable = false;
  bool loading = false;
  List<XFile> images = [];
  String? error;

  final districts = const [
    'Markaz',
    'Yangi hayot',
    'Qorasaroy',
    'Oltinsoy',
    "Bog'iston",
    'Chust tumani',
  ];

  @override
  void initState() {
    super.initState();
    fetchCategories().then((value) {
      if (mounted) setState(() => categories = value);
    });
  }

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage();
    setState(() => images = picked.take(10).toList());
  }

  Future<void> submit() async {
    if (!session.isLoggedIn) {
      final ok = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
      if (ok != true) return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    try {
      if (images.isEmpty) {
        throw ApiException('Kamida 1 ta rasm yuklang');
      }
      final uploaded = await uploadImages(images);
      await apiPost('/api/ads', {
        'title': titleController.text.trim(),
        'description': descriptionController.text.trim(),
        'category': category,
        'price': num.tryParse(priceController.text) ?? 0,
        'priceCurrency': 'UZS',
        'priceNegotiable': negotiable,
        'latitude': mapLat,
        'longitude': mapLng,
        'district': district,
        'phone': phoneController.text.trim(),
        'telegram': telegramController.text.trim(),
        'images': uploaded,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("E'lon yuborildi. Admin tasdiqlaydi.")),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E'lon joylash")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(hintText: 'Sarlavha'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: descriptionController,
            maxLines: 4,
            decoration: const InputDecoration(hintText: 'Tavsif'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            key: ValueKey('category-$category'),
            initialValue: category.isEmpty ? null : category,
            decoration: const InputDecoration(hintText: 'Kategoriya'),
            items: categories
                .map(
                  (item) => DropdownMenuItem(
                    value: item.slug,
                    child: Text('${item.emoji} ${item.label}'),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => category = value ?? ''),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: "Narx (so'm)"),
          ),
          SwitchListTile(
            title: const Text('Narx kelishiladi'),
            value: negotiable,
            onChanged: (value) => setState(() => negotiable = value),
          ),
          DropdownButtonFormField<String>(
            key: ValueKey('district-$district'),
            initialValue: district,
            items: districts
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) => setState(() => district = value ?? 'Markaz'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(hintText: 'Telefon'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: telegramController,
            decoration: const InputDecoration(hintText: 'Telegram (ixtiyoriy)'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: pickImages,
            icon: const Icon(Icons.photo),
            label: Text(images.isEmpty
                ? 'Rasmlar tanlash'
                : '${images.length} ta rasm tanlandi'),
          ),
          if (error != null) ...[
            const SizedBox(height: 12),
            Text(error!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 16),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: loading ? null : submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                foregroundColor: Colors.white,
              ),
              child: Text(loading ? 'Yuborilmoqda...' : "E'lonni yuborish"),
            ),
          ),
        ],
      ),
    );
  }
}
