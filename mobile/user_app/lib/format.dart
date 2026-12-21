import 'package:intl/intl.dart';

String formatPrice(num price, String currency, bool negotiable) {
  if (negotiable) {
    return 'Narx kelishiladi';
  }
  if (currency == 'USD') {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0)
        .format(price);
  }
  final formatted = NumberFormat('#,###', 'uz').format(price);
  return "$formatted so'm";
}

String formatDate(String iso) {
  final date = DateTime.tryParse(iso);
  if (date == null) {
    return iso;
  }
  return DateFormat('dd.MM.yyyy').format(date.toLocal());
}

const Map<String, String> adStatusLabels = {
  'PENDING': 'Kutilmoqda',
  'APPROVED': 'Faol',
  'REJECTED': 'Rad etilgan',
  'SOLD': 'Sotilgan',
  'DELETED': "O'chirilgan",
};
