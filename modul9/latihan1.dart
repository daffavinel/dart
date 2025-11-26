class CategoryManager {
  final List<String> _categories = ['Makanan', 'Transportasi', 'Tagihan'];

  void addCategory(String category) {
    if (category.trim().isEmpty) {
      print('❌ Nama kategori tidak boleh kosong');
      return;
    }
    if (_categories.contains(category)) {
      print('Kategori "$category" sudah ada');
      return;
    }
    _categories.add(category);
    print('✅ Kategori "$category" berhasil ditambahkan');
  }

  void removeCategory(String category) {
    if (_categories.remove(category)) {
      print('Kategori "$category" berhasil dihapus');
    } else {
      print('Kategori "$category" tidak ditemukan');
    }
  }

  List<String> get allCategories => List.unmodifiable(_categories);
}

void main() {
  var manager = CategoryManager();

  print('Kategori awal: ${manager.allCategories}');
  manager.addCategory('Hiburan');
  manager.addCategory('Makanan'); // duplikat
  manager.removeCategory('Tagihan');
  print('Kategori akhir: ${manager.allCategories}');
}
