import 'package:chust_elon_admin/demo_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('demo admin data is available without API', () {
    expect(demoAds.isNotEmpty, true);
    expect(demoAnalytics()['pendingAds'], 1);
  });
}
