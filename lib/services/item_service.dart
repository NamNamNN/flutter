import 'package:flutter/foundation.dart';
import '../models/item.dart';

class ItemService extends ChangeNotifier {
  final List<Item> _items = [];

  ItemService() {
    _initSampleData();
  }

  List<Item> get items => _items;

  void _initSampleData() {
    _items.addAll([
      Item(id: 'I001', name: 'Bút bi', supplierId: 'S001', quantity: 100, price: 5000),
      Item(id: 'I002', name: 'Vở 100 trang', supplierId: 'S002', quantity: 50, price: 12000),
    ]);
  }

  void addItem(Item item) {
    _items.add(item);
    notifyListeners();
  }

  void updateItem(Item updated) {
    final index = _items.indexWhere((i) => i.id == updated.id);
    if (index != -1) {
      _items[index] = updated;
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((i) => i.id == id);
    notifyListeners();
  }
}
