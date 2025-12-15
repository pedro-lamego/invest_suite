import 'package:intl/intl.dart';

final NumberFormat _compactCurrency = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

String formatCompactCurrency(num value) => _compactCurrency.format(value);
