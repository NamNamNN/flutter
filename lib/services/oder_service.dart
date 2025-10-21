import 'package:flutter/foundation.dart';
import '../models/oder.dart';
import '../services/customer_service.dart';

class OrderService extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order, {CustomerService? customerService}) {
    // Tính tổng tiền
    order.total = order.items.fold(0,
            (sum, item) => sum + item.quantity * item.price);

    _orders.add(order);

    // Cập nhật tổng tiền khách hàng
    if (customerService != null) {
      final customer = customerService.customers
          .firstWhere((c) => c.id == order.customerId);
      customer.totalSpent += order.total;
      customerService.notifyListeners();
    }

    notifyListeners();
  }

  void updateOrder(Order updated, {CustomerService? customerService}) {
    final index = _orders.indexWhere((o) => o.id == updated.id);
    if (index != -1) {
      // Trừ tổng cũ của khách hàng
      if (customerService != null) {
        final oldOrder = _orders[index];
        final customer = customerService.customers
            .firstWhere((c) => c.id == oldOrder.customerId);
        customer.totalSpent -= oldOrder.total;
      }

      // Tính tổng tiền mới
      updated.total = updated.items.fold(0,
              (sum, item) => sum + item.quantity * item.price);

      _orders[index] = updated;

      // Cộng tổng mới cho khách hàng
      if (customerService != null) {
        final customer = customerService.customers
            .firstWhere((c) => c.id == updated.customerId);
        customer.totalSpent += updated.total;
        customerService.notifyListeners();
      }

      notifyListeners();
    }
  }

  void removeOrder(String id, {CustomerService? customerService}) {
    final index = _orders.indexWhere((o) => o.id == id);
    if (index != -1) {
      final order = _orders[index];
      // Trừ tổng tiền khỏi khách hàng
      if (customerService != null) {
        final customer = customerService.customers
            .firstWhere((c) => c.id == order.customerId);
        customer.totalSpent -= order.total;
        customerService.notifyListeners();
      }

      _orders.removeAt(index);
      notifyListeners();
    }
  }
}
