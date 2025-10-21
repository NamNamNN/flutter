import 'package:flutter/foundation.dart';
import '../models/supplier.dart';

class SupplierService extends ChangeNotifier {
  final List<Supplier> _suppliers = [];

  SupplierService() {
    _initSampleData();
  }

  List<Supplier> get suppliers => _suppliers;

  void _initSampleData() {
    _suppliers.addAll([
      Supplier(id: 'S001', name: 'Công ty ABC', address: 'Ha Noi', phone: '0123456789'),
      Supplier(id: 'S002', name: 'Công ty XYZ', address: 'Da Nang', phone: '0987654321'),
    ]);
  }

  void addSupplier(Supplier supplier) {
    _suppliers.add(supplier);
    notifyListeners();
  }

  void updateSupplier(Supplier updated) {
    final index = _suppliers.indexWhere((s) => s.id == updated.id);
    if (index != -1) {
      _suppliers[index] = updated;
      notifyListeners();
    }
  }

  void removeSupplier(String id) {
    _suppliers.removeWhere((s) => s.id == id);
    notifyListeners();
  }
}
