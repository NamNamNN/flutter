import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/oder.dart';
import '../services/oder_service.dart';
import '../services/customer_service.dart';
import '../services/item_service.dart';
import '../models/item.dart';
import '../models/customer.dart';

// Lưu ý: Tên file, lớp và service nên được đổi thành 'Order' thay vì 'Oder'
// Ví dụ: class OrderPage extends StatelessWidget { ... }

class OderPage extends StatelessWidget {
  const OderPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng context.watch cho tất cả các service nếu chúng chứa dữ liệu
    // mà UI cần tự động cập nhật khi thay đổi.
    final orderService = context.watch<OrderService>();
    final customerService = context.watch<CustomerService>(); // Đã sửa từ read sang watch
    final itemService = context.watch<ItemService>();         // Đã sửa từ read sang watch

    final Color mainBlue = Colors.blueAccent;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orderService.orders.length,
        itemBuilder: (context, index) {
          final order = orderService.orders[index];

          // Logic tìm kiếm khách hàng sử dụng orElse trả về đối tượng giả
          final customer = customerService.customers
              .firstWhere(
                (c) => c.id == order.customerId,
            orElse: () => Customer(
              id: 'unknown',
              name: 'Khách hàng không rõ', // Đã sửa tên tiếng Việt
              address: '',
              phone: '',
            ),
          );

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: ListTile(
              title: Text('Đơn hàng ${order.id}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Khách hàng: ${customer.name}'),
                  ...order.items.map((oi) {
                    final item = itemService.items.firstWhere(
                          (i) => i.id == oi.itemId,
                      orElse: () => Item(
                        id: 'unknown',
                        name: 'Sản phẩm không rõ', // Đã sửa tên tiếng Việt
                        supplierId: 'unknown',
                        quantity: 0,
                        price: 0,
                      ),
                    );
                    return Text(
                        '${item.name} - SL: ${oi.quantity} - Đơn giá: ${oi.price}'); // Sửa hiển thị ngắn gọn hơn
                  }),
                  Text('Tổng tiền: ${order.total}'),
                ],
              ),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _showEditDialog(
                        context, order, orderService, customerService, itemService),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => orderService.removeOrder(
                      order.id,
                      customerService: customerService,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: mainBlue,
        child: const Icon(Icons.add),
        onPressed: () => _showAddDialog(context, orderService, customerService, itemService),
      ),
    );
  }

  void _showAddDialog(BuildContext context, OrderService orderService,
      CustomerService customerService, ItemService itemService) {
    final idController = TextEditingController();

    // Đảm bảo không truy cập index [0] nếu danh sách trống
    Customer? selectedCustomer =
    customerService.customers.isNotEmpty ? customerService.customers[0] : null;

    Map<String, int> itemQuantities = {};

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text('Thêm đơn hàng'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min, // Đảm bảo dialog không quá cao
                children: [
                  TextField(
                    controller: idController,
                    decoration: const InputDecoration(labelText: 'Mã đơn'),
                  ),
                  DropdownButtonFormField<Customer>(
                    value: selectedCustomer,
                    decoration:
                    const InputDecoration(labelText: 'Chọn khách hàng'),
                    items: customerService.customers
                        .map((c) => DropdownMenuItem(
                      value: c,
                      child: Text(c.name),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCustomer = value;
                      });
                    },
                    // Thêm validator đơn giản nếu cần thiết
                    validator: (value) => value == null ? 'Vui lòng chọn khách hàng' : null,
                  ),
                  const SizedBox(height: 10),
                  const Text('Chọn sản phẩm:', style: TextStyle(fontWeight: FontWeight.bold)),

                  // Chỉ hiển thị 5 sản phẩm đầu tiên để tránh cuộn quá nhiều, tùy chỉnh theo nhu cầu
                  ...itemService.items.take(5).map((item) {
                    int qty = itemQuantities[item.id] ?? 0;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        children: [
                          Expanded(child: Text('${item.name} (${item.price})')),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 60,
                            child: TextFormField( // Sử dụng TextFormField để dễ validate hơn
                              initialValue: qty > 0 ? qty.toString() : '',
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                hintText: 'SL',
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 0, horizontal: 8),
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  // Xử lý khi giá trị thay đổi
                                  int parsedQty = int.tryParse(value) ?? 0;
                                  if (parsedQty > 0) {
                                    itemQuantities[item.id] = parsedQty;
                                  } else {
                                    itemQuantities.remove(item.id);
                                  }
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  // Thông báo nếu có nhiều sản phẩm hơn 5 (nếu sử dụng take(5))
                  if (itemService.items.length > 5)
                    Text('...và ${itemService.items.length - 5} sản phẩm khác.',
                        style: const TextStyle(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Hủy')),
              ElevatedButton(
                onPressed: () {
                  if (selectedCustomer == null || itemQuantities.isEmpty || idController.text.trim().isEmpty) return;

                  List<OrderItem> orderItems = itemQuantities.entries
                      .map((e) => OrderItem(
                    itemId: e.key,
                    quantity: e.value,
                    price: itemService.items
                        .firstWhere((i) => i.id == e.key)
                        .price,
                  ))
                      .toList();

                  final order = Order(
                    id: idController.text.trim(),
                    customerId: selectedCustomer!.id,
                    items: orderItems,
                    // LỖI ĐÃ ĐƯỢC SỬA: BỎ 'total: 0'
                  );

                  orderService.addOrder(order, customerService: customerService);

                  Navigator.pop(context);
                },
                child: const Text('Thêm'),
              ),
            ],
          )),
    );
  }

  void _showEditDialog(BuildContext context, Order order, OrderService orderService,
      CustomerService customerService, ItemService itemService) {

    // LỖI ĐÃ ĐƯỢC SỬA: Xử lý an toàn null bằng indexWhere
    final customerIndex = customerService.customers
        .indexWhere((c) => c.id == order.customerId);

    Customer? selectedCustomer = customerIndex != -1
        ? customerService.customers[customerIndex]
        : null;

    Map<String, int> itemQuantities =
    {for (var oi in order.items) oi.itemId: oi.quantity};

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text('Sửa đơn hàng'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<Customer>(
                    value: selectedCustomer,
                    decoration:
                    const InputDecoration(labelText: 'Chọn khách hàng'),
                    items: customerService.customers
                        .map((c) => DropdownMenuItem(
                      value: c,
                      child: Text(c.name),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCustomer = value;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  const Text('Chỉnh sửa sản phẩm:', style: TextStyle(fontWeight: FontWeight.bold)),

                  // Chỉ hiển thị các sản phẩm có liên quan (hoặc tất cả)
                  ...itemService.items.map((item) {
                    int qty = itemQuantities[item.id] ?? 0;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        children: [
                          Expanded(child: Text('${item.name} (${item.price})')),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 60,
                            child: TextFormField(
                              initialValue: qty > 0 ? qty.toString() : '',
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                hintText: 'SL',
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 0, horizontal: 8),
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  int parsedQty = int.tryParse(value) ?? 0;
                                  if (parsedQty > 0) {
                                    itemQuantities[item.id] = parsedQty;
                                  } else {
                                    itemQuantities.remove(item.id);
                                  }
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Hủy')),
              ElevatedButton(
                onPressed: () {
                  if (selectedCustomer == null || itemQuantities.isEmpty) return;

                  List<OrderItem> orderItems = itemQuantities.entries
                      .map((e) => OrderItem(
                    itemId: e.key,
                    quantity: e.value,
                    price: itemService.items
                        .firstWhere((i) => i.id == e.key)
                        .price,
                  ))
                      .toList();

                  final updatedOrder = Order(
                    id: order.id,
                    customerId: selectedCustomer!.id,
                    items: orderItems,
                    // LỖI ĐÃ ĐƯỢC SỬA: BỎ 'total: 0'
                  );

                  orderService.updateOrder(updatedOrder,
                      customerService: customerService);

                  Navigator.pop(context);
                },
                child: const Text('Lưu'),
              ),
            ],
          )),
    );
  }
}