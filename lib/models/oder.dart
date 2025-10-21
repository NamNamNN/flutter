class OrderItem {
  final String itemId;
  int quantity;
  double price; // giá 1 sản phẩm

  OrderItem({required this.itemId, required this.quantity, required this.price});

  double get subtotal => quantity * price; // tiền cho món này
}

class Order {
  final String id;
  final String customerId;
  final List<OrderItem> items;
  double total;

  Order({
    required this.id,
    required this.customerId,
    required this.items,
  }) : total = items.fold(0, (sum, item) => sum + item.subtotal); // tự tính tổng
}
