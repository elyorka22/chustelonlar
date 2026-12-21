import 'package:chust_elon/demo_data.dart';
import 'package:chust_elon/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formatPrice uses som for UZS', () {
    expect(formatPrice(1500, 'UZS', false).contains("so'm"), true);
  });

  test('formatPrice shows negotiable label', () {
    expect(formatPrice(0, 'UZS', true), 'Narx kelishiladi');
  });

  test('demo ads are available without API', () {
    expect(demoCategories.length, 4);
    expect(filterDemoAds().isNotEmpty, true);
    expect(demoChegirmalar.isNotEmpty, true);
    final categories = demoGet('/api/categories') as List<dynamic>;
    expect(categories.length, 4);
  });
}
