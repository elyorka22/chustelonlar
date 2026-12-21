import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../api.dart';
import '../config.dart';
import '../session.dart';
import '../theme.dart';

class CreateChegirmaScreen extends StatefulWidget {
  const CreateChegirmaScreen({super.key});

  @override
  State<CreateChegirmaScreen> createState() => _CreateChegirmaScreenState();
}

class _CreateChegirmaScreenState extends State<CreateChegirmaScreen> {
  final businessController = TextEditingController();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final discountController = TextEditingController(text: '-20%');
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  String category = 'food';
  String district = 'Markaz';
  List<XFile> images = [];
  bool loading = false;
  String? error;

  Future<void> submit() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      if (session.user?.role != 'BUSINESS' && session.user?.role != 'ADMIN') {
        throw ApiException('Chegirma joylash uchun biznes akkaunt kerak');
      }
      if (images.isEmpty) throw ApiException('Kamida bitta rasm yuklang');
      final uploaded = await uploadImages(images);
      final urls = uploaded.map((item) => item['fullUrl'] as String).toList();
      await apiPost('/api/chegirmalar', {
        'businessName': businessController.text.trim(),
        'title': titleController.text.trim(),
        'description': descriptionController.text.trim(),
        'discountLabel': discountController.text.trim(),
        'category': category,
        'imageUrls': urls,
        'latitude': mapLat,
        'longitude': mapLng,
        'district': district,
        'address': addressController.text.trim(),
        'phone': phoneController.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Chegirma yuborildi')),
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
      appBar: AppBar(title: const Text('Chegirma joylash')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: businessController,
            decoration: const InputDecoration(hintText: "Do'kon nomi"),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(hintText: 'Sarlavha'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: discountController,
            decoration: const InputDecoration(hintText: 'Chegirma, masalan -30%'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: descriptionController,
            maxLines: 3,
            decoration: const InputDecoration(hintText: 'Tavsif'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            key: ValueKey('chegirma-$category'),
            initialValue: category,
            items: const [
              DropdownMenuItem(value: 'food', child: Text('Oziq-ovqat')),
              DropdownMenuItem(value: 'clothing', child: Text('Kiyim')),
              DropdownMenuItem(value: 'tech', child: Text('Texnika')),
              DropdownMenuItem(value: 'beauty', child: Text("Go'zallik")),
              DropdownMenuItem(value: 'services', child: Text('Xizmatlar')),
              DropdownMenuItem(value: 'other', child: Text('Boshqa')),
            ],
            onChanged: (value) => setState(() => category = value ?? 'other'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            decoration: const InputDecoration(hintText: 'Telefon'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: addressController,
            decoration: const InputDecoration(hintText: 'Manzil'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () async {
              final picked = await ImagePicker().pickMultiImage();
              setState(() => images = picked.take(5).toList());
            },
            child: Text(images.isEmpty
                ? 'Rasmlar tanlash'
                : '${images.length} ta rasm'),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(error!, style: const TextStyle(color: Colors.red)),
            ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: loading ? null : submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
            ),
            child: Text(loading ? 'Yuborilmoqda...' : 'Yuborish'),
          ),
        ],
      ),
    );
  }
}
