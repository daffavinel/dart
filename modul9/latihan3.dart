class User {
  final String username;
  final List<Map<String, dynamic>> expenses = [];

  User(this.username);

  void addExpense(String desc, double amount, String category) {
    expenses.add({
      'desc': desc,
      'amount': amount,
      'category': category,
      'date': DateTime.now(),
    });
    print('[$username] Menambah pengeluaran $desc: \$${amount.toStringAsFixed(2)}');
  }

  void showExpenses() {
    print('Pengeluaran $username:');
    for (var e in expenses) {
      print('- ${e['desc']} | ${e['category']} | \$${e['amount']}');
    }
  }
}

class UserManager {
  final Map<String, User> _users = {};
  User? _currentUser;

  void register(String username) {
    if (_users.containsKey(username)) {
      print('Username sudah digunakan');
      return;
    }
    _users[username] = User(username);
    print('✅ Akun "$username" berhasil dibuat');
  }

  void login(String username) {
    if (_users.containsKey(username)) {
      _currentUser = _users[username];
      print('Selamat datang, $username!');
    } else {
      print('❌ Akun tidak ditemukan');
    }
  }

  User? get currentUser => _currentUser;
}

void main() {
  var userManager = UserManager();

  userManager.register('dava');
  userManager.register('aderiya');

  userManager.login('dava');
  userManager.currentUser?.addExpense('Nasi Goreng', 25, 'Makanan');

  userManager.login('aderiya');
  userManager.currentUser?.addExpense('Kopi', 15, 'Hiburan');

  userManager._users['dava']?.showExpenses();
  userManager._users['aderiya']?.showExpenses();
}
