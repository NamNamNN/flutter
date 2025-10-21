import 'package:flutter/foundation.dart';
import '../models/customer.dart';

class CustomerService extends ChangeNotifier {
  final List<Customer> _customers = [];

  CustomerService() {
    _initSampleData();
  }

  List<Customer> get customers => _customers;

  void _initSampleData() {
    _customers.addAll([
      Customer(id: 'C001', name: 'Nguyen Van A', address: 'Ha Noi', phone: '0123456789', totalSpent: 500000),
      Customer(id: 'C002', name: 'Tran Thi B', address: 'Da Nang', phone: '0987654321', totalSpent: 250000),
    ]);
  }

  void addCustomer(Customer customer) {
    _customers.add(customer);
    notifyListeners();
  }

  void updateCustomer(Customer updated) {
    final index = _customers.indexWhere((c) => c.id == updated.id);
    if (index != -1) {
      _customers[index] = updated;
      notifyListeners();
    }
  }

  void removeCustomer(String id) {
    _customers.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
