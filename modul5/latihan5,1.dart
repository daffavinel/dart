// main.dart

class Expense {
  final String description;
  final double amount;
  final String category;
  final DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // 🔢 Hitung minggu ke berapa (tanpa package intl)
  int getWeekNumber() {
    // Hitung hari keberapa dalam tahun
    int dayOfYear = int.parse(
      date.difference(DateTime(date.year, 1, 1)).inDays.toString(),
    ) + 1;

    // Rumus sederhana untuk week number
    return ((dayOfYear - date.weekday + 10) / 7).floor();
  }

  // 📅 Kuartal (1–4)
  int getQuarter() {
    return ((date.month - 1) ~/ 3) + 1;
  }

  // 📆 Cek apakah akhir pekan
  bool isWeekend() {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }
}

void main() {
  var expense = Expense(
    description: 'Brunch akhir pekan',
    amount: 45.00,
    category: 'Makanan',
    date: DateTime(2025, 10, 11), // Sabtu
  );

  print('Kuartal: ${expense.getQuarter()}');
  print('Akhir pekan? ${expense.isWeekend()}');
  print('Minggu ke-${expense.getWeekNumber()} dalam tahun');
}
