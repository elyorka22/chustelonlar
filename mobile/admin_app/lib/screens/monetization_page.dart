import 'package:flutter/material.dart';

import '../api.dart';

class MonetizationPage extends StatefulWidget {
  const MonetizationPage({super.key});

  @override
  State<MonetizationPage> createState() => _MonetizationPageState();
}

class _MonetizationPageState extends State<MonetizationPage> {
  final controllers = <String, TextEditingController>{};
  String? message;

  final fields = const [
    ['coinValueUzs', "1 monetka narxi (so'm)"],
    ['topPromotionCost', 'TOP narxi'],
    ['vipPromotionCost', 'VIP narxi'],
    ['urgentPromotionCost', 'Shoshilinch narxi'],
    ['chegirmaListingCost', 'Chegirma joylash'],
    ['newUserWelcomeBonus', 'Yangi user bonusi'],
    ['newBusinessWelcomeBonus', 'Biznes bonusi'],
    ['freeListingsLimit', 'Bepul e\'lon limiti'],
  ];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final data = await apiGet('/api/admin/monetization') as Map<String, dynamic>;
    for (final field in fields) {
      controllers[field[0]] = TextEditingController(text: '${data[field[0]]}');
    }
    if (mounted) setState(() {});
  }

  Future<void> save() async {
    final body = <String, dynamic>{};
    controllers.forEach((key, controller) {
      body[key] = int.tryParse(controller.text) ?? 0;
    });
    await apiPatch('/api/admin/monetization', body);
    setState(() => message = 'Saqlangan');
  }

  @override
  Widget build(BuildContext context) {
    if (controllers.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...fields.map(
          (field) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: controllers[field[0]],
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: field[1],
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ),
        ElevatedButton(onPressed: save, child: const Text('Saqlash')),
        if (message != null) Text(message!),
      ],
    );
  }
}
