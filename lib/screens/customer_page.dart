import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/customer.dart';
import '../services/customer_service.dart';

class CustomerPage extends StatelessWidget {
  const CustomerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final customerService = context.watch<CustomerService>();
    final Color mainBlue = Colors.blueAccent;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customerService.customers.length,
        itemBuilder: (context, index) {
          final customer = customerService.customers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: ListTile(
              title: Text(customer.name),
              subtitle: Text(
                  'Địa chỉ: ${customer.address}\nSĐT: ${customer.phone}\nTổng tiền đã dùng: ${customer.totalSpent}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _showEditDialog(context, customer),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () =>
                        customerService.removeCustomer(customer.id),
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
        onPressed: () => _showAddDialog(context),
      ),
    );
  }

  // Dialog thêm khách hàng
  void _showAddDialog(BuildContext context) {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm khách hàng'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: 'Mã khách hàng')),
              TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Tên khách hàng')),
              TextField(
                  controller: addressController,
                  decoration: const InputDecoration(labelText: 'Địa chỉ')),
              TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Số điện thoại'),
                  keyboardType: TextInputType.phone),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          ElevatedButton(
            onPressed: () {
              final customer = Customer(
                id: idController.text.trim(),
                name: nameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim(),
              );
              context.read<CustomerService>().addCustomer(customer);
              Navigator.pop(context);
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  // Dialog sửa khách hàng
  void _showEditDialog(BuildContext context, Customer customer) {
    final nameController = TextEditingController(text: customer.name);
    final addressController = TextEditingController(text: customer.address);
    final phoneController = TextEditingController(text: customer.phone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sửa khách hàng'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Tên khách hàng')),
              TextField(
                  controller: addressController,
                  decoration: const InputDecoration(labelText: 'Địa chỉ')),
              TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Số điện thoại'),
                  keyboardType: TextInputType.phone),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          ElevatedButton(
            onPressed: () {
              final updated = customer.copyWith(
                name: nameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim(),
              );
              context.read<CustomerService>().updateCustomer(updated);
              Navigator.pop(context);
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }
}
