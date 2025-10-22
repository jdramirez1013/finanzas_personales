import 'package:intl/intl.dart';

String toMoney(double amount) {
  final NumberFormat currency = NumberFormat('#,##0', 'es_CO');
  return '\$ ${currency.format(amount)}';
}
