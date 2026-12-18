import 'package:flutter/foundation.dart';

class FavoritModel extends ChangeNotifier {
  final Set<String> _favorit = {};
  Set<String> get favorit => Set.unmodifiable(_favorit);
  bool isFavorit(String nama) => _favorit.contains(nama);
  void toggle(String nama) {
    if (!_favorit.add(nama)) _favorit.remove(nama);
    notifyListeners();
  }
}

class PengajuanModel extends ChangeNotifier {
  final List<String> _daftar = [];
  List<String> get daftar => List.unmodifiable(_daftar);
  int get totalPengajuan => _daftar.length;
  void tambah(String nama) {
    _daftar.add(nama);
    notifyListeners();
  }

  int kirimSemua() {
    final jumlah = _daftar.length;
    if (jumlah == 0) return 0;
    _daftar.clear();
    notifyListeners();
    return jumlah;
  }
}
