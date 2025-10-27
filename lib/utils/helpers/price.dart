import 'package:intl/intl.dart';

class PriceHelper {
  static String formatPrice(double value) {
    final formatter = NumberFormat('#,###');
    return formatter.format(value);
  }
}

