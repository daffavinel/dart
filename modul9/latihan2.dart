class Budget {
  final String category;
  final double limit;
  double spent = 0;

  Budget(this.category, this.limit);

  void addExpense(double amount) {
    spent += amount;
    if (spent > limit) {
      print('Pengeluaran kategori "$category" melebihi limit!');
    } else if (spent > limit * 0.8) {
      print('Pengeluaran "$category" sudah mencapai 80% dari limit.');
    }
  }

  void report() {
    print('[$category] Dihabiskan: \$${spent.toStringAsFixed(2)} / \$${limit.toStringAsFixed(2)}');
  }
}

class BudgetManager {
  final Map<String, Budget> _budgets = {};

  void setBudget(String category, double limit) {
    _budgets[category] = Budget(category, limit);
    print('✅ Budget untuk $category ditetapkan: \$${limit.toStringAsFixed(2)}');
  }

  void addExpense(String category, double amount) {
    if (!_budgets.containsKey(category)) {
      print('❌ Tidak ada budget untuk kategori "$category"');
      return;
    }
    _budgets[category]!.addExpense(amount);
  }

  void generateReport() {
    print('LAPORAN BUDGET');
    for (var budget in _budgets.values) {
      budget.report();
    }
  }
}

void main() {
  var bm = BudgetManager();
  bm.setBudget('Makanan', 500);
  bm.setBudget('Transportasi', 300);

  bm.addExpense('Makanan', 400);
  bm.addExpense('Makanan', 150);
  bm.addExpense('Transportasi', 100);

  bm.generateReport();
}
