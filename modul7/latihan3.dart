class Expense {
  String description;
  double amount;
  String category;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
  });

  void printDetails() {
    print('   DETAIL PENGELUARAN');
    print('   Deskripsi: $description');
    print('   Jumlah: Rp${amount.toStringAsFixed(2)}');
    print('   Kategori: $category');
  }
}

class RecurringExpense extends Expense {
  String frequency; // contoh: 'bulanan', 'mingguan'

  RecurringExpense({
    required String description,
    required double amount,
    required String category,
    required this.frequency,
  }) : super(
          description: description,
          amount: amount,
          category: category,
        );

  double yearlyTotal() {
    if (frequency.toLowerCase() == 'bulanan') return amount * 12;
    if (frequency.toLowerCase() == 'mingguan') return amount * 52;
    return amount; // default
  }

  @override
  void printDetails() {
    super.printDetails();
    print('   Frekuensi: $frequency');
    print('   Proyeksi tahunan: Rp${yearlyTotal().toStringAsFixed(2)}');
  }
}

class SubscriptionExpense extends RecurringExpense {
  String provider;
  String plan;
  DateTime startDate;
  DateTime? endDate;

  SubscriptionExpense({
    required String description,
    required double amount,
    required this.provider,
    required this.plan,
    required this.startDate,
    this.endDate,
  }) : super(
          description: description,
          amount: amount,
          category: 'Langganan',
          frequency: 'bulanan',
        );

  bool isActive() {
    DateTime now = DateTime.now();
    if (endDate == null) return true; // tidak ada endDate → masih aktif
    return now.isBefore(endDate!);
  }

  int getRemainingMonths() {
    if (endDate == null) return -1; // unlimited
    DateTime now = DateTime.now();
    if (now.isAfter(endDate!)) return 0;

    int months = (endDate!.year - now.year) * 12 +
                 (endDate!.month - now.month);
    return months;
  }

  double getTotalCost() {
    if (endDate == null) {
      return yearlyTotal();
    }

    int months = (endDate!.year - startDate.year) * 12 +
                 (endDate!.month - startDate.month);
    return amount * months;
  }

  @override
  void printDetails() {
    print('📱 LANGGANAN');
    print('   $description ($provider - $plan)');
    print('   Biaya: Rp${amount.toStringAsFixed(2)}/bulan');
    print('   Mulai: ${startDate.toString().split(" ")[0]}');

    if (endDate != null) {
      print('   Berakhir: ${endDate.toString().split(" ")[0]}');
      print('   Sisa: ${getRemainingMonths()} bulan');
    } else {
      print('   Berakhir: Tidak pernah (berkelanjutan)');
    }

    print('   Status: ${isActive() ? "Aktif ✅" : "Expired ❌"}');
    print('   Total biaya: Rp${getTotalCost().toStringAsFixed(2)}');
  }
}

void main() {
  var netflix = SubscriptionExpense(
    description: 'Netflix Premium',
    amount: 186000,
    provider: 'Netflix',
    plan: 'Premium 4K',
    startDate: DateTime(2024, 1, 1),
    endDate: null, 
  );

  var adobe = SubscriptionExpense(
    description: 'Adobe Creative Cloud',
    amount: 800000,
    provider: 'Adobe',
    plan: 'Semua Apps',
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 12, 31),
  );

  netflix.printDetails();
  adobe.printDetails();
}
