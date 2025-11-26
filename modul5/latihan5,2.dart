// main.dart
import 'dart:math';

class Expense {
  final String description;
  final double amount;
  final String category;
  final DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  // ISO week number (Monday = 1, Sunday = 7)
  int getWeekNumber() {
    final DateTime d = DateTime(date.year, date.month, date.day);
    final int weekday = d.weekday; // 1..7
    final DateTime thursday = d.add(Duration(days: 4 - weekday));
    final int yearOfThursday = thursday.year;
    final DateTime jan4 = DateTime(yearOfThursday, 1, 4);
    final DateTime week1Monday = jan4.subtract(Duration(days: jan4.weekday - 1));
    final int weekNo = (thursday.difference(week1Monday).inDays ~/ 7) + 1;
    return weekNo;
  }

  int getQuarter() => ((date.month - 1) ~/ 3) + 1;

  bool isWeekend() => date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;

  // Format sederhana tanpa package eksternal
  String getFormattedAmountSimple() => 'Rp${amount.toStringAsFixed(2)}';

  // Pembulatan ke integer terdekat
  double getAmountRoundedToInteger() => amount.roundToDouble();

  // Pembulatan ke N desimal
  double getAmountRoundedDecimals(int decimals) {
    if (decimals < 0) return amount;
    double factor = pow(10, decimals).toDouble();
    return ( (amount * factor).round() ) / factor;
  }

  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  double projectedYearly() => amount * 12;
}

void main() {
  var subscription = Expense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
    date: DateTime(2025, 10, 11), // Sabtu
  );

  print('Jumlah (simple): ${subscription.getFormattedAmountSimple()}');
  print('Dibulatkan (int): ${subscription.getAmountRoundedToInteger().toStringAsFixed(2)}');
  print('Dibulatkan (2 desimal): ${subscription.getAmountRoundedDecimals(2).toStringAsFixed(2)}');
  print('Rata-rata harian (30 hari): ${subscription.getDailyAverage(30).toStringAsFixed(2)}');
  print('Proyeksi tahunan: ${subscription.projectedYearly().toStringAsFixed(2)}');
  print('Kuartal: ${subscription.getQuarter()}');
  print('Akhir pekan? ${subscription.isWeekend()}');
  print('Minggu ke-${subscription.getWeekNumber()} dalam tahun');
}
