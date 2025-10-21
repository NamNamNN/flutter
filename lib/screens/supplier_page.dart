import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/supplier.dart';
import '../services/supplier_service.dart';

class SupplierPage extends StatelessWidget {
  const SupplierPage({super.key});

  @override
  Widget build(BuildContext context) {
    final supplierService = context.watch<SupplierService>();
    final Color mainBlue = Colors.blueAccent;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: supplierService.suppliers.length,
        itemBuilder: (context, index) {
          final supplier = supplierService.suppliers[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: ListTile(
              title: Text(supplier.name),
              subtitle: Text('Địa chỉ: ${supplier.address}\nSĐT: ${supplier.phone}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _showEditDialog(context, supplier),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => supplierService.removeSupplier(supplier.id),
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

  // Dialog thêm mới
  void _showAddDialog(BuildContext context) {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm nhà cung cấp'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: idController, decoration: const InputDecoration(labelText: 'Mã nhà cung cấp')),
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Tên nhà cung cấp')),
              TextField(controller: addressController, decoration: const InputDecoration(labelText: 'Địa chỉ')),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Số điện thoại'), keyboardType: TextInputType.phone),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          ElevatedButton(
            onPressed: () {
              final supplier = Supplier(
                id: idController.text.trim(),
                name: nameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim(),
              );
              context.read<SupplierService>().addSupplier(supplier);
              Navigator.pop(context);
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  // Dialog sửa
  void _showEditDialog(BuildContext context, Supplier supplier) {
    final nameController = TextEditingController(text: supplier.name);
    final addressController = TextEditingController(text: supplier.address);
    final phoneController = TextEditingController(text: supplier.phone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sửa nhà cung cấp'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Tên nhà cung cấp')),
              TextField(controller: addressController, decoration: const InputDecoration(labelText: 'Địa chỉ')),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Số điện thoại'), keyboardType: TextInputType.phone),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          ElevatedButton(
            onPressed: () {
              final updated = supplier.copyWith(
                name: nameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim(),
              );
              context.read<SupplierService>().updateSupplier(updated);
              Navigator.pop(context);
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }
}
